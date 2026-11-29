import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/success_screen/success_screen.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/user/user_repository.dart';
import 'package:renteasy_app/features/authentication/models/user_model.dart';
import 'package:renteasy_app/navigation_menu.dart';
import 'package:renteasy_app/utilities/constants/text_strings.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();

  /// Variables
  final hidePassword = true.obs;
  final hideConfirmPassword = true.obs;
  final privacyPolicy = true.obs;

  final fullName = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  /// -- SIGNUP (Direct Account Creation without OTP)
  Future<void> signup() async {
    try {
      // 1. Start Loading
      AppFullScreenLoader.openLoadingDialog('We are processing your information...');

      // 2. Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      // 3. Form Validation
      if (!signUpFormKey.currentState!.validate()) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      // 4. Privacy Policy Check
      if (!privacyPolicy.value) {
        AppFullScreenLoader.stopLoading();
        AppLoaders.warningSnackBar(
          title: 'Accept Privacy Policy',
          message: 'In order to create an account, you must read and accept the Terms of Use & Privacy Policy.',
        );
        return;
      }

      // 5. Register user in Firebase Authentication (Email & Password)
      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(email.text.trim(), password.text.trim());

      // 6. Save Authenticated user data in Cloud Firestore (`users/{uid}`)
      final newUser = UserModel(
        uid: userCredential.user!.uid,
        fullName: fullName.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        role: 'tenant',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      // 7. Remove Loader
      AppFullScreenLoader.stopLoading();

      // 8. Show Success Message
      AppLoaders.successSnackBar(
        title: 'Congratulations',
        message: 'Your account has been created!',
      );

      // 9. Redirect directly to Success Screen -> Home (NavigationMenu)
      Get.offAll(
        () => SuccessScreen(
          title: AppTexts.yourAccountCreatedTitle,
          subTitle: AppTexts.yourAccountCreatedSubTitle,
          onPressed: () => Get.offAll(() => const NavigationMenu()),
        ),
      );
    } catch (e) {
      // Remove Loader
      AppFullScreenLoader.stopLoading();

      // Show Generic Error to the user
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    fullName.dispose();
    email.dispose();
    phoneNumber.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}
