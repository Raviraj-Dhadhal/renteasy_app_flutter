import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/search_filter_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class FilterRoomType extends StatelessWidget {
  const FilterRoomType({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SearchFilterController.instance;
    final List<Map<String, dynamic>> roomOptions = [
      {'title': 'Private', 'icon': Icons.person_outline},
      {'title': 'Shared', 'icon': Icons.groups_outlined},
      {'title': '1BHK', 'icon': Icons.home_outlined},
      {'title': '2BHK', 'icon': Icons.apartment_outlined},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Room Type',
          style: TextStyle(
            fontSize: AppSizes.fontSizeMd + 1,
            fontWeight: FontWeight.bold,
            fontFamily: 'poppins',
            color: AppColors.primaryTextColor,
          ),
        ),
        const SizedBox(height: 12.0),
        Obx(() {
          final selectedRoom = controller.selectedRoomType.value;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.8,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
            ),
            itemCount: roomOptions.length,
            itemBuilder: (context, index) {
              final option = roomOptions[index];
              final title = option['title'] as String;
              final isSelected = selectedRoom == title;

              return GestureDetector(
                onTap: () {
                  controller.selectedRoomType.value = isSelected ? '' : title;
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.button : AppColors.propertyContainerBG,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(
                      color: isSelected ? AppColors.button : const Color(0xFFE4E4ED),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        option['icon'],
                        size: 18,
                        color: isSelected ? Colors.white : AppColors.secondaryTextColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.secondaryTextColor,
                          fontSize: AppSizes.fontSizeSm,
                          fontFamily: 'poppins',
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}
