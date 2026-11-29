import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/style/button_styles.dart';
import 'package:renteasy_app/features/authentication/controllers/login_controller.dart';
import 'package:renteasy_app/features/authentication/screens/pass_config/forgot_pass.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/constants/text_strings.dart';
import 'package:renteasy_app/utilities/validators/validation.dart';

class AppLoginForm extends StatelessWidget {
  const AppLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Form(
      key: controller.loginFormKey,
      child: Column(
        children: [
          // Email Field
          TextFormField(
            controller: controller.email,
            validator: AppValidators.validateEmail,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.mail_outline),
              hintText: AppTexts.emailAddress,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
              ),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields),

          // Password Field
          Obx(
            () => TextFormField(
              controller: controller.password,
              obscureText: controller.hidePassword.value,
              validator: (value) => AppValidators.validateEmptyText('Password', value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                hintText: AppTexts.password,
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                  icon: Icon(
                    controller.hidePassword.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
                ),
              ),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields / 2),

          // Remember Me & Forgot Password
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Remember Me Checkbox
              Row(
                children: [
                  Obx(
                    () => Checkbox(
                      value: controller.rememberMe.value,
                      onChanged: (value) => controller.rememberMe.value = !controller.rememberMe.value,
                    ),
                  ),
                  Text(
                    AppTexts.rememberMe,
                    style: TextStyle(
                      fontSize: AppSizes.fontSizeSm,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                ],
              ),

              // Forgot Password
              TextButton(
                onPressed: () => Get.to(() => ForgotPassScreen()),
                child: Text(
                  AppTexts.forgetPassword,
                  style: const TextStyle(color: AppColors.button),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.spaceBtwSections),

          // Sign In Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.emailAndPasswordSignIn(),
              style: AppButtonStyles.primaryButton,
              child: Text(
                AppTexts.signIn,
                style: TextStyle(fontSize: AppSizes.fontSizeLg),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
