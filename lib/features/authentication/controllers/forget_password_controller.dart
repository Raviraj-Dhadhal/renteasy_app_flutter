import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/features/authentication/screens/pass_config/reset_pass.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  /// Variables
  final email = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();

  /// Send Password Reset Email
  Future<void> sendPasswordResetEmail() async {
    try {
      // 1. Start Loading
      AppFullScreenLoader.openLoadingDialog('Processing your request...');

      // 2. Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      // 3. Form Validation
      if (!forgetPasswordFormKey.currentState!.validate()) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      // 4. Send Email to Reset Password
      await AuthenticationRepository.instance
          .sendPasswordResetEmail(email.text.trim());

      // 5. Remove Loader
      AppFullScreenLoader.stopLoading();

      // 6. Show Success Screen Notification
      AppLoaders.successSnackBar(
        title: 'Email Sent',
        message: 'Email Link Sent to Reset your Password.',
      );

      // 7. Redirect to Reset Password Screen
      Get.to(() => ResetPassScreen(email: email.text.trim()));
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Resend Password Reset Email
  Future<void> resendPasswordResetEmail(String targetEmail) async {
    try {
      // 1. Start Loading
      AppFullScreenLoader.openLoadingDialog('Processing your request...');

      // 2. Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      // 3. Resend Email to Reset Password
      await AuthenticationRepository.instance.sendPasswordResetEmail(targetEmail);

      // 4. Remove Loader
      AppFullScreenLoader.stopLoading();

      // 5. Show Success Notification
      AppLoaders.successSnackBar(
        title: 'Email Sent',
        message: 'Email Link Sent to Reset your Password.',
      );
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    email.dispose();
    super.onClose();
  }
}
