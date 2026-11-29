import 'package:flutter/material.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class PropertyDetailAmenities extends StatelessWidget {
  const PropertyDetailAmenities({super.key, this.property});

  final PropertyModel? property;

  IconData _iconForAmenity(String title) {
    final t = title.toLowerCase();
    if (t.contains('wi-fi') || t.contains('wifi')) return Icons.wifi;
    if (t.contains('ac')) return Icons.ac_unit;
    if (t.contains('security')) return Icons.shield_outlined;
    if (t.contains('gym')) return Icons.fitness_center;
    if (t.contains('parking')) return Icons.local_parking;
    if (t.contains('kitchen')) return Icons.kitchen;
    if (t.contains('laundry')) return Icons.local_laundry_service_outlined;
    return Icons.check_circle_outline;
  }

  @override
  Widget build(BuildContext context) {
    final List<String> amenityTitles = (property != null && property!.amenities.isNotEmpty)
        ? property!.amenities
        : ['Wi-Fi', 'AC', 'Security', 'Furnished'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amenities',
          style: TextStyle(
            fontSize: AppSizes.fontSizeMd,
            fontWeight: FontWeight.bold,
            fontFamily: 'poppins',
            color: AppColors.primaryTextColor,
          ),
        ),
        const SizedBox(height: 10.0),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: amenityTitles.map((title) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
              decoration: BoxDecoration(
                color: AppColors.propertyContainerBG,
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: const Color(0xFFEBEBF5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_iconForAmenity(title), size: 16, color: AppColors.secondaryTextColor),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppSizes.fontSizeXs,
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryTextColor,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
