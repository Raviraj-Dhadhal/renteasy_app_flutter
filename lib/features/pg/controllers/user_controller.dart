import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/user/user_repository.dart';
import 'package:renteasy_app/features/authentication/models/user_model.dart';
import 'package:renteasy_app/features/authentication/screens/login/login.dart';
import 'package:renteasy_app/features/pg/screens/profile/widgets/re_authenticate_user_login_form.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/helpers/network_manager.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final profileLoading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;

  final hidePassword = true.obs;
  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    fetchUserRecord();
  }

  /// Fetch user record ONCE from Firestore to minimize reads
  Future<void> fetchUserRecord() async {
    try {
      profileLoading.value = true;
      final fetchedUser = await userRepository.fetchUserDetails();
      user(fetchedUser);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLoading.value = false;
    }
  }

  /// Save user record from any Registration Provider (Google, etc.)
  Future<void> saveUserRecord(UserCredential? userCredentials) async {
    try {
      // Refresh user record first to avoid overwriting existing profile data
      await fetchUserRecord();

      if (user.value.uid.isEmpty && userCredentials != null) {
        final firebaseUser = userCredentials.user;
        if (firebaseUser == null) return;

        final newUser = UserModel(
          uid: firebaseUser.uid,
          fullName: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
          phoneNumber: firebaseUser.phoneNumber ?? '',
          profilePicture: firebaseUser.photoURL ?? '',
          role: 'tenant',
        );

        await userRepository.saveUserRecord(newUser);
        user(newUser);
      }
    } catch (e) {
      AppLoaders.warningSnackBar(
        title: 'Data not saved',
        message: 'Something went wrong while saving your information. You can re-save your data in your Profile.',
      );
    }
  }

  /// Update user profile fields in Firestore & local Rx<UserModel>
  Future<void> updateUserProfile({
    required String fullName,
    required String phoneNumber,
    required String city,
    required String gender,
    required String dob,
  }) async {
    try {
      AppFullScreenLoader.openLoadingDialog('Updating your profile...');

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      final updatedFields = {
        'fullName': fullName.trim(),
        'phoneNumber': phoneNumber.trim(),
        'city': city.trim(),
        'gender': gender.trim(),
        'dob': dob.trim(),
      };

      await userRepository.updateSingleField(updatedFields);

      // Update local Rx user so Home & Profile update instantly with 0 extra reads
      user.update((val) {
        if (val != null) {
          val.fullName = fullName.trim();
          val.phoneNumber = phoneNumber.trim();
          val.city = city.trim();
          val.gender = gender.trim();
          val.dob = dob.trim();
        }
      });

      AppFullScreenLoader.stopLoading();
      AppLoaders.successSnackBar(
        title: 'Profile Updated',
        message: 'Your profile details have been updated successfully!',
      );
      Get.back();
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Pick profile picture from gallery, save to local app folder, and store path in Firestore
  Future<void> uploadLocalProfilePicture() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxHeight: 512,
        maxWidth: 512,
      );
      if (image == null) return;

      final appDir = await getApplicationDocumentsDirectory();
      final uid = user.value.uid.isNotEmpty ? user.value.uid : 'local';
      final localPath = '${appDir.path}/profile_${uid}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final savedFile = await File(image.path).copy(localPath);

      await userRepository.updateSingleField({'profilePicture': savedFile.path});

      user.update((val) {
        if (val != null) {
          val.profilePicture = savedFile.path;
        }
      });

      AppLoaders.successSnackBar(
        title: 'Photo Updated',
        message: 'Your profile picture has been saved!',
      );
    } catch (e) {
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Delete Account Warning Popup
  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(AppSizes.md),
      title: 'Delete Account',
      middleText:
          'Are you sure you want to delete your account permanently? This action is not reversible and all of your data will be removed permanently.',
      confirm: ElevatedButton(
        onPressed: () async => deleteUserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.error,
          side: const BorderSide(color: AppColors.error),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('Delete', style: TextStyle(color: Colors.white)),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: const Text('Cancel'),
      ),
    );
  }

  /// Delete User Account
  void deleteUserAccount() async {
    try {
      AppFullScreenLoader.openLoadingDialog('Processing...');

      final auth = AuthenticationRepository.instance;
      final providerData = auth.authUser?.providerData;
      if (providerData == null || providerData.isEmpty) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      final provider = providerData.map((e) => e.providerId).first;
      if (provider == 'google.com') {
        await auth.signInWithGoogle();
        await auth.deleteAccount();
        AppFullScreenLoader.stopLoading();
        Get.offAll(() => const LoginScreen());
      } else if (provider == 'password') {
        AppFullScreenLoader.stopLoading();
        Get.to(() => const ReAuthLoginForm());
      }
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.warningSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Re-Authenticate before deleting Email/Password user
  Future<void> reAuthenticateEmailAndPasswordUser() async {
    try {
      AppFullScreenLoader.openLoadingDialog('Processing...');

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      if (!reAuthFormKey.currentState!.validate()) {
        AppFullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.reAuthenticateWithEmailAndPassword(
        verifyEmail.text.trim(),
        verifyPassword.text.trim(),
      );
      await AuthenticationRepository.instance.deleteAccount();

      AppFullScreenLoader.stopLoading();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.warningSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    verifyEmail.dispose();
    verifyPassword.dispose();
    super.onClose();
  }
}
