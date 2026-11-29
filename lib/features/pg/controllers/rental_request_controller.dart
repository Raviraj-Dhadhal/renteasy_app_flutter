import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/rental_request/rental_request_repository.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/features/pg/models/rental_request_model.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class RentalRequestController extends GetxController {
  static RentalRequestController get instance => Get.find();

  final rentalRequestRepository = Get.put(RentalRequestRepository());

  final fullName = TextEditingController();
  final mobileNumber = TextEditingController();
  final email = TextEditingController();
  final messageToOwner = TextEditingController();
  final GlobalKey<FormState> rentalFormKey = GlobalKey<FormState>();

  final moveInDate = ''.obs;
  final selectedDuration = '11 Months'.obs;
  final selectedOccupants = '1 Person'.obs;
  final isAgreed = true.obs;
  final isConfirmed = false.obs;

  final List<String> durations = ['6 Months', '11 Months', '12 Months', '24 Months'];
  final List<String> occupantsList = ['1 Person', '2 Persons', '3 Persons', '4+ Persons'];

  @override
  void onInit() {
    super.onInit();
    _prefillUserDetails();
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    moveInDate.value = _formatDate(tomorrow);
  }

  void _prefillUserDetails() {
    if (Get.isRegistered<UserController>()) {
      final currentUser = UserController.instance.user.value;
      fullName.text = currentUser.fullName;
      mobileNumber.text = currentUser.phoneNumber;
      email.text = currentUser.email;
    }
  }

  String _formatDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '${date.year}-$m-$d';
  }

  Future<void> pickMoveInDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      moveInDate.value = _formatDate(picked);
    }
  }

  /// Submit rental request to Firestore `rental_requests` collection
  Future<void> submitRentalRequest({
    required String propertyId,
    required String ownerId,
    required String propertyTitle,
    required String propertyLocation,
    required String propertyPrice,
    required String propertyImage,
  }) async {
    try {
      AppFullScreenLoader.openLoadingDialog('Submitting rental request...');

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
          message: 'Please log in to submit a rental request.',
        );
        return;
      }

      final alreadyRequested = await rentalRequestRepository.hasActiveRentalRequest(
        tenantId: tenantId,
        propertyId: propertyId,
      );
      if (alreadyRequested) {
        AppFullScreenLoader.stopLoading();
        AppLoaders.warningSnackBar(
          title: 'Request Already Sent',
          message: 'You already have an active rental request for $propertyTitle.',
        );
        return;
      }

      final request = RentalRequestModel(
        propertyId: propertyId,
        propertyTitle: propertyTitle,
        propertyLocation: propertyLocation,
        propertyPrice: propertyPrice,
        propertyImage: propertyImage,
        ownerId: ownerId,
        tenantId: tenantId,
        fullName: fullName.text.trim(),
        mobileNumber: mobileNumber.text.trim(),
        email: email.text.trim(),
        moveInDate: moveInDate.value,
        rentalDuration: selectedDuration.value,
        occupants: selectedOccupants.value,
        messageToOwner: messageToOwner.text.trim(),
        status: 'pending',
      );

      await rentalRequestRepository.createRentalRequest(request);

      AppFullScreenLoader.stopLoading();
      AppLoaders.successSnackBar(
        title: 'Request Submitted',
        message: 'Your rental request for $propertyTitle has been sent to the owner!',
      );
      Get.close(2);
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    fullName.dispose();
    mobileNumber.dispose();
    email.dispose();
    messageToOwner.dispose();
    super.onClose();
  }
}
