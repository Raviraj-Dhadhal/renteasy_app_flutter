import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/support/support_repository.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/features/pg/models/support_ticket_model.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class ContactUsController extends GetxController {
  static ContactUsController get instance => Get.find();

  final supportRepository = Get.put(SupportRepository());

  final fullName = TextEditingController();
  final email = TextEditingController();
  final subject = TextEditingController();
  final message = TextEditingController();
  final GlobalKey<FormState> contactFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    _prefillUserDetails();
  }

  void _prefillUserDetails() {
    if (Get.isRegistered<UserController>()) {
      final currentUser = UserController.instance.user.value;
      fullName.text = currentUser.fullName;
      email.text = currentUser.email;
    }
  }

  /// Submit support ticket to Firestore `support_tickets` collection
  Future<void> submitTicket() async {
    try {
      if (!contactFormKey.currentState!.validate()) return;

      AppFullScreenLoader.openLoadingDialog('Sending your message...');

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      final userId = AuthenticationRepository.instance.authUser?.uid ?? '';

      final ticket = SupportTicketModel(
        userId: userId,
        fullName: fullName.text.trim(),
        email: email.text.trim(),
        subject: subject.text.trim(),
        message: message.text.trim(),
        status: 'open',
      );

      await supportRepository.createTicket(ticket);

      subject.clear();
      message.clear();
      contactFormKey.currentState?.reset();
      _prefillUserDetails();
      FocusManager.instance.primaryFocus?.unfocus();

      AppFullScreenLoader.stopLoading();
      AppLoaders.successSnackBar(
        title: 'Message Sent',
        message: 'Thank you for contacting RentEasy support! We will get back to you soon.',
      );
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    fullName.dispose();
    email.dispose();
    subject.dispose();
    message.dispose();
    super.onClose();
  }
}
