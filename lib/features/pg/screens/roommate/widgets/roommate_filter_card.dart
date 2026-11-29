import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/roommate_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class RoommateFilterCard extends StatelessWidget {
  const RoommateFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RoommateController.instance;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Column(
        children: [
          // Location / Name Search Input
          TextField(
            controller: controller.locationController,
            onChanged: (val) => controller.locationQuery.value = val,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.button, size: 20),
              hintText: 'Search by city or name (e.g. Ahmedabad)',
              hintStyle: const TextStyle(
                fontSize: 12.0,
                color: Color(0xFF9E9EAF),
                fontFamily: 'poppins',
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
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
          const SizedBox(height: 12.0),

          // Gender Filter & Reset Row
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: const Color(0xFFE2E2EA)),
                  ),
                  child: Obx(
                    () => DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedGender.value,
                        isExpanded: true,
                        icon: const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.secondaryTextColor),
                        style: const TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryTextColor,
                          fontFamily: 'poppins',
                        ),
                        items: controller.genderOptions
                            .map((g) => DropdownMenuItem<String>(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) controller.selectedGender.value = val;
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: controller.resetFilters,
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFEDEAFD),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
                  padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 13.0),
                ),
                child: const Text(
                  'Reset',
                  style: TextStyle(
                    color: AppColors.button,
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
