import 'package:flutter/material.dart';
import 'package:renteasy_app/features/pg/controllers/book_visit_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/validators/validation.dart';

class BookVisitDetailsForm extends StatelessWidget {
  const BookVisitDetailsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BookVisitController.instance;

    return Form(
      key: controller.visitFormKey,
      child: Column(
        children: [
          _buildTextField(
            controller: controller.fullName,
            hint: 'Full Name',
            validator: (value) => AppValidators.validatorFullName(value),
          ),
          const SizedBox(height: 10.0),
          _buildTextField(
            controller: controller.phoneNumber,
            hint: 'Phone Number',
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Phone number is required.';
              }
              final digits = value.replaceAll(RegExp(r'\D'), '');
              if (digits.length < 10) {
                return 'Enter a valid 10-digit phone number.';
              }
              return null;
            },
          ),
          const SizedBox(height: 10.0),
          _buildTextField(
            controller: controller.email,
            hint: 'Email Address',
            keyboardType: TextInputType.emailAddress,
            validator: (value) => AppValidators.validateEmail(value),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF9E9EAF),
          fontSize: 13.0,
          fontFamily: 'poppins',
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: const BorderSide(color: Color(0xFFE4E4ED)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: const BorderSide(color: AppColors.button, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}
