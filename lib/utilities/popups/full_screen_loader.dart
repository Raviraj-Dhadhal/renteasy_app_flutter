import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class AppFullScreenLoader {
  /// Open a full-screen loading dialog with the given text.
  static void openLoadingDialog(String text) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: AppColors.backgroundColor,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: AppColors.button),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryTextColor,
                    decoration: TextDecoration.none,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Close the currently open loading dialog.
  static void stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
