import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/chips/filter_chip_pill.dart';
import 'package:renteasy_app/features/pg/controllers/search_filter_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class FilterPropertyType extends StatelessWidget {
  const FilterPropertyType({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SearchFilterController.instance;
    final List<String> propertyTypes = ['Flat', 'PG', 'Room', 'Hostel', 'Villa', 'Studio', 'Co-Living'];
    final List<String> genderOptions = ['Male', 'Female', 'Any'];

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Property Type
          Text(
            'Property Type',
            style: TextStyle(
              fontSize: AppSizes.fontSizeMd + 1,
              fontWeight: FontWeight.bold,
              fontFamily: 'poppins',
              color: AppColors.primaryTextColor,
            ),
          ),
          const SizedBox(height: 12.0),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: propertyTypes.map((type) {
              final isSelected = controller.selectedPropertyType.value == type;
              return RFilterChipPill(
                label: type,
                isSelected: isSelected,
                onTap: () {
                  controller.selectedPropertyType.value = isSelected ? '' : type;
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24.0),

          // Gender Preference
          Text(
            'Gender Preference',
            style: TextStyle(
              fontSize: AppSizes.fontSizeMd + 1,
              fontWeight: FontWeight.bold,
              fontFamily: 'poppins',
              color: AppColors.primaryTextColor,
            ),
          ),
          const SizedBox(height: 12.0),
          Row(
            children: genderOptions.map((gender) {
              final isSelected = controller.selectedGender.value == gender;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: GestureDetector(
                    onTap: () => controller.selectedGender.value = gender,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.button : AppColors.propertyContainerBG,
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(
                          color: isSelected ? AppColors.button : const Color(0xFFE4E4ED),
                        ),
                      ),
                      child: Text(
                        gender,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.secondaryTextColor,
                          fontSize: AppSizes.fontSizeSm,
                          fontFamily: 'poppins',
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
