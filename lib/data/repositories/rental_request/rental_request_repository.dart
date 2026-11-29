import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/rental_request_model.dart';
import 'package:renteasy_app/utilities/exceptions/firebase_exceptions.dart';
import 'package:renteasy_app/utilities/exceptions/platform_exceptions.dart';

class RentalRequestRepository extends GetxController {
  static RentalRequestRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Check if the tenant already has an active (pending/approved) rental request for this property
  Future<bool> hasActiveRentalRequest({
    required String tenantId,
    required String propertyId,
  }) async {
    try {
      final snapshot = await _db
          .collection('rental_requests')
          .where('tenantId', isEqualTo: tenantId)
          .where('propertyId', isEqualTo: propertyId)
          .get();
      return snapshot.docs.any((doc) {
        final status = (doc.data()['status'] ?? 'pending').toString().toLowerCase();
        return status == 'pending' || status == 'approved';
      });
    } catch (_) {
      return false;
    }
  }

  /// Save a new rental request in Firestore `rental_requests` collection
  Future<String> createRentalRequest(RentalRequestModel request) async {
    try {
      final docRef = _db.collection('rental_requests').doc();
      final data = request.toJson();
      data['requestId'] = docRef.id;
      await docRef.set(data);
      return docRef.id;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while submitting your rental request. Please try again.';
    }
  }

  /// Stream rental requests submitted by the current tenant
  Stream<List<RentalRequestModel>> streamTenantRentalRequests(String tenantId) {
    return _db
        .collection('rental_requests')
        .where('tenantId', isEqualTo: tenantId)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => RentalRequestModel.fromSnapshot(doc)).toList());
  }
}
