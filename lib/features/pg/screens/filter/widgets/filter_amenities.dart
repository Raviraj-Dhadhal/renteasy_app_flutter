import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/chips/filter_chip_pill.dart';
import 'package:renteasy_app/features/pg/controllers/search_filter_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class FilterAmenities extends StatelessWidget {
  const FilterAmenities({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SearchFilterController.instance;
    final List<Map<String, dynamic>> amenities = [
      {'title': 'Wi-Fi', 'icon': Icons.wifi},
      {'title': 'AC', 'icon': Icons.ac_unit},
      {'title': 'Parking', 'icon': Icons.local_parking},
      {'title': 'Kitchen', 'icon': Icons.kitchen},
      {'title': 'Laundry', 'icon': Icons.local_laundry_service_outlined},
      {'title': 'Attached Bathroom', 'icon': Icons.bathtub_outlined},
      {'title': 'Furnished', 'icon': Icons.chair_outlined},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Amenities Heading
        Text(
          'Amenities',
          style: TextStyle(
            fontSize: AppSizes.fontSizeMd + 1,
            fontWeight: FontWeight.bold,
            fontFamily: 'poppins',
            color: AppColors.primaryTextColor,
          ),
        ),
        const SizedBox(height: 12.0),
        Obx(
          () => Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: amenities.map((item) {
              final title = item['title'] as String;
              final icon = item['icon'] as IconData;
              final isSelected = controller.selectedAmenities.contains(title);

              return RFilterChipPill(
                label: title,
                icon: icon,
                isSelected: isSelected,
                onTap: () => controller.toggleAmenity(title),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
