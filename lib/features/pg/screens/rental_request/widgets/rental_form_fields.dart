import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/rental_request_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/validators/validation.dart';

class RentalFormFields extends StatelessWidget {
  const RentalFormFields({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RentalRequestController.instance;

    return Form(
      key: controller.rentalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInputField(
            label: 'Full Name',
            controller: controller.fullName,
            validator: (value) => AppValidators.validatorFullName(value),
          ),
          const SizedBox(height: 12.0),
          _buildInputField(
            label: 'Mobile Number',
            controller: controller.mobileNumber,
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Mobile number is required.';
              }
              final digits = value.replaceAll(RegExp(r'\D'), '');
              if (digits.length < 10) {
                return 'Enter a valid 10-digit mobile number.';
              }
              return null;
            },
          ),
          const SizedBox(height: 12.0),
          _buildInputField(
            label: 'Email Address',
            controller: controller.email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => AppValidators.validateEmail(value),
          ),
          const SizedBox(height: 12.0),

          // Preferred Move-in Date
          _buildFieldLabel('Preferred Move-in Date'),
          const SizedBox(height: 6.0),
          GestureDetector(
            onTap: () => controller.pickMoveInDate(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 13.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: const Color(0xFFE2E2EA)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => Text(
                      controller.moveInDate.value.isEmpty ? 'Select Date' : controller.moveInDate.value,
                      style: TextStyle(
                        fontSize: 13.0,
                        color: controller.moveInDate.value.isEmpty
                            ? const Color(0xFF9E9EAF)
                            : AppColors.primaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                  ),
                  const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.button),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12.0),

          // Duration & Occupants Row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFieldLabel('Rental Duration'),
                    const SizedBox(height: 6.0),
                    Obx(
                      () => _buildDropdown(
                        value: controller.selectedDuration.value,
                        items: controller.durations,
                        onChanged: (val) {
                          if (val != null) controller.selectedDuration.value = val;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFieldLabel('Occupants'),
                    const SizedBox(height: 6.0),
                    Obx(
                      () => _buildDropdown(
                        value: controller.selectedOccupants.value,
                        items: controller.occupantsList,
                        onChanged: (val) {
                          if (val != null) controller.selectedOccupants.value = val;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),

          // Message to Owner
          _buildFieldLabel('Message to Owner'),
          const SizedBox(height: 6.0),
          TextField(
            controller: controller.messageToOwner,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Tell the owner a bit about yourself...',
              hintStyle: const TextStyle(
                color: Color(0xFF9E9EAF),
                fontSize: 13.0,
                fontFamily: 'poppins',
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(14.0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Color(0xFFE2E2EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: AppColors.button, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w600,
        color: AppColors.secondaryTextColor,
        fontFamily: 'poppins',
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label),
        const SizedBox(height: 6.0),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(
            fontSize: 13.0,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 13.0),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Color(0xFFE2E2EA)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: AppColors.button, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE2E2EA)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.secondaryTextColor),
          style: const TextStyle(
            fontSize: 12.0,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
          items: items
              .map((item) => DropdownMenuItem<String>(value: item, child: Text(item)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
