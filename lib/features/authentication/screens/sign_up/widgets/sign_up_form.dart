import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/style/button_styles.dart';
import 'package:renteasy_app/features/authentication/controllers/signup_controller.dart';
import 'package:renteasy_app/features/authentication/screens/sign_up/widgets/terms_and_conditions_checkbox.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/constants/text_strings.dart';
import 'package:renteasy_app/utilities/validators/validation.dart';

class AppSignUpForm extends StatelessWidget {
  const AppSignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Form(
      key: controller.signUpFormKey,
      child: Column(
        children: [
          // Full Name
          TextFormField(
            controller: controller.fullName,
            validator: AppValidators.validatorFullName,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.person_outline),
              hintText: AppTexts.fullName,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
              ),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields),

          // Email Address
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

          // Phone Number
          TextFormField(
            controller: controller.phoneNumber,
            validator: AppValidators.validatePhoneNumber,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.phone_outlined),
              hintText: AppTexts.phoneNo,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
              ),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields),

          // Password
          Obx(
            () => TextFormField(
              controller: controller.password,
              obscureText: controller.hidePassword.value,
              validator: AppValidators.validatePassword,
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
          SizedBox(height: AppSizes.spaceBtwInputFields),

          // Confirm Password
          Obx(
            () => TextFormField(
              controller: controller.confirmPassword,
              obscureText: controller.hideConfirmPassword.value,
              validator: (value) => AppValidators.validateConfirmPassword(value, controller.password.text),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_reset),
                hintText: AppTexts.confirmPassword,
                suffixIcon: IconButton(
                  onPressed: () => controller.hideConfirmPassword.value = !controller.hideConfirmPassword.value,
                  icon: Icon(
                    controller.hideConfirmPassword.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
                ),
              ),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields),

          // Terms & Conditions Checkbox
          const AppTermsAndConditionsCheckbox(),
          SizedBox(height: AppSizes.spaceBtwSections),

          // Create Account Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.signup(),
              style: AppButtonStyles.primaryButton,
              child: Text(
                AppTexts.createAccount,
                style: TextStyle(fontSize: AppSizes.fontSizeLg),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
