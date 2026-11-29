import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/visit/visit_repository.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/features/pg/models/visit_model.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class BookVisitController extends GetxController {
  static BookVisitController get instance => Get.find();

  final visitRepository = Get.put(VisitRepository());

  final selectedDate = DateTime.now().add(const Duration(days: 1)).obs;
  final focusedMonth = DateTime(DateTime.now().year, DateTime.now().month).obs;
  final selectedTime = '11:30 AM'.obs;
  final selectedPurpose = 'View Property'.obs;

  final fullName = TextEditingController();
  final phoneNumber = TextEditingController();
  final email = TextEditingController();
  final specialRequest = TextEditingController();
  final GlobalKey<FormState> visitFormKey = GlobalKey<FormState>();

  final List<String> timeSlots = ['10:00 AM', '11:30 AM', '1:00 PM'];
  final List<String> purposes = ['View Property', 'Finalize Rental', 'Meet Owner', 'Other'];

  @override
  void onInit() {
    super.onInit();
    _prefillUserDetails();
  }

  void _prefillUserDetails() {
    if (Get.isRegistered<UserController>()) {
      final currentUser = UserController.instance.user.value;
      fullName.text = currentUser.fullName;
      phoneNumber.text = currentUser.phoneNumber;
      email.text = currentUser.email;
    }
  }

  void selectDate(DateTime date) {
    final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    if (date.isBefore(today)) return;
    selectedDate.value = date;
  }

  void previousMonth() {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    final prev = DateTime(focusedMonth.value.year, focusedMonth.value.month - 1);
    if (!prev.isBefore(currentMonth)) {
      focusedMonth.value = prev;
    }
  }

  void nextMonth() {
    focusedMonth.value = DateTime(focusedMonth.value.year, focusedMonth.value.month + 1);
  }

  String get formattedVisitDate {
    final d = selectedDate.value;
    final month = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$month-$day';
  }

  /// Submit visit booking to Firestore `visits` collection
  Future<void> submitVisit({
    required String propertyId,
    required String propertyTitle,
    required String propertyLocation,
    required String propertyImage,
    required String ownerId,
  }) async {
    try {
      if (visitFormKey.currentState != null && !visitFormKey.currentState!.validate()) {
        AppLoaders.warningSnackBar(
          title: 'Invalid Details',
          message: 'Please check your Full Name, Phone Number, and Email.',
        );
        return;
      }

      AppFullScreenLoader.openLoadingDialog('Scheduling your visit...');

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      final tenantId = AuthenticationRepository.instance.authUser?.uid ?? '';
      if (tenantId.isEmpty) {
        AppFullScreenLoader.stopLoading();
        AppLoaders.warningSnackBar(
          title: 'Sign in required',
          message: 'Please log in to schedule a property visit.',
        );
        return;
      }

      final alreadyBooked = await visitRepository.hasVisitForPropertyOnDate(
        tenantId: tenantId,
        propertyId: propertyId,
        visitDate: formattedVisitDate,
      );
      if (alreadyBooked) {
        AppFullScreenLoader.stopLoading();
        AppLoaders.warningSnackBar(
          title: 'Already Booked',
          message: 'You already have a visit scheduled for $propertyTitle on $formattedVisitDate.',
        );
        return;
      }

      final visit = VisitModel(
        propertyId: propertyId,
        propertyTitle: propertyTitle,
        propertyLocation: propertyLocation,
        propertyImage: propertyImage,
        ownerId: ownerId,
        tenantId: tenantId,
        tenantName: fullName.text.trim(),
        tenantPhone: phoneNumber.text.trim(),
        tenantEmail: email.text.trim(),
        visitDate: formattedVisitDate,
        timeSlot: selectedTime.value,
        purpose: selectedPurpose.value,
        specialRequest: specialRequest.text.trim(),
        status: 'pending',
      );

      await visitRepository.createVisit(visit);

      AppFullScreenLoader.stopLoading();
      AppLoaders.successSnackBar(
        title: 'Visit Scheduled',
        message: 'Your visit for $propertyTitle on $formattedVisitDate at ${selectedTime.value} is sent to the owner!',
      );
      Get.back();
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    fullName.dispose();
    phoneNumber.dispose();
    email.dispose();
    specialRequest.dispose();
    super.onClose();
  }
}
