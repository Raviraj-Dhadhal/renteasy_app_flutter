import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class PayRentController extends GetxController {
  static PayRentController get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final isLoading = true.obs;
  final Rx<PropertyModel?> approvedProperty = Rx<PropertyModel?>(null);

  final promoController = TextEditingController();
  final appliedCouponCode = ''.obs;
  final discountPercent = 0.0.obs;
  final isApplyingCoupon = false.obs;

  final double transactionFee = 5.0;
  final double gstTax = 12.50;

  @override
  void onInit() {
    super.onInit();
    loadApprovedProperty();
  }

  /// Load ONLY the PG where the current user is approved by the owner
  Future<void> loadApprovedProperty() async {
    try {
      isLoading.value = true;
      approvedProperty.value = null;

      final uid = AuthenticationRepository.instance.authUser?.uid ?? '';
      if (uid.isEmpty) return;

      String propertyId = '';

      final reqSnap = await _db
          .collection('rental_requests')
          .where('tenantId', isEqualTo: uid)
          .where('status', isEqualTo: 'approved')
          .limit(1)
          .get();

      if (reqSnap.docs.isNotEmpty) {
        propertyId = (reqSnap.docs.first.data()['propertyId'] ?? '').toString();
      } else {
        final userDoc = await _db.collection('users').doc(uid).get();
        if (userDoc.exists) {
          propertyId = (userDoc.data()?['assignedPropertyId'] ?? '').toString();
        }
      }

      if (propertyId.isEmpty) return;

      final allProps = PropertyController.instance.allProperties;
      final cached = allProps.where((p) => p.propertyId == propertyId).toList();
      if (cached.isNotEmpty) {
        approvedProperty.value = cached.first;
      } else {
        final propDoc = await _db.collection('properties').doc(propertyId).get();
        if (propDoc.exists) {
          approvedProperty.value = PropertyModel.fromSnapshot(propDoc);
        }
      }
    } catch (_) {
      approvedProperty.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Validate and apply a percentage coupon from Firestore `coupons` collection
  Future<void> applyPromoCode() async {
    final code = promoController.text.trim().toUpperCase();
    if (code.isEmpty) {
      AppLoaders.warningSnackBar(title: 'Empty Code', message: 'Please enter a coupon code.');
      return;
    }

    try {
      isApplyingCoupon.value = true;
      Map<String, dynamic>? couponData;

      final doc = await _db.collection('coupons').doc(code).get();
      if (doc.exists) {
        couponData = doc.data();
      } else {
        final query = await _db
            .collection('coupons')
            .where('code', isEqualTo: code)
            .limit(1)
            .get();
        if (query.docs.isNotEmpty) {
          couponData = query.docs.first.data();
        }
      }

      if (couponData == null || couponData['isActive'] == false) {
        AppLoaders.warningSnackBar(
          title: 'Invalid Coupon',
          message: 'Coupon "$code" is not valid or has expired.',
        );
        return;
      }

      // Supports both number (10) and string ("10%" or "10")
      final rawPercent = couponData['discountPercent'] ?? couponData['discount'] ?? 0;
      final cleaned = rawPercent.toString().replaceAll('%', '').trim();
      final parsedPercent = double.tryParse(cleaned) ?? 0.0;

      if (parsedPercent <= 0 || parsedPercent > 100) {
        AppLoaders.warningSnackBar(
          title: 'Invalid Discount',
          message: 'Coupon discount percentage is invalid.',
        );
        return;
      }

      appliedCouponCode.value = code;
      discountPercent.value = parsedPercent;
      AppLoaders.successSnackBar(
        title: 'Coupon Applied',
        message: '$code applied for ${parsedPercent.toStringAsFixed(0)}% discount!',
      );
    } catch (e) {
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isApplyingCoupon.value = false;
    }
  }

  void removePromoCode() {
    promoController.clear();
    appliedCouponCode.value = '';
    discountPercent.value = 0.0;
  }

  double get monthlyRent => approvedProperty.value?.price ?? 0.0;
  double get maintenance => approvedProperty.value?.maintenance ?? 0.0;
  double get subtotal => monthlyRent + maintenance;
  double get discountAmount => subtotal * (discountPercent.value / 100);
  double get discountedSubtotal => (subtotal - discountAmount).clamp(0.0, double.infinity);
  double get totalPayable => discountedSubtotal + transactionFee + gstTax;

  String formatAmount(double amount) => '₹${amount.toStringAsFixed(2)}';

  @override
  void onClose() {
    promoController.dispose();
    super.onClose();
  }
}
