import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/owner_profile.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/popups/contact_preview_dialog.dart';

class PropertyDetailOwnerCard extends StatelessWidget {
  const PropertyDetailOwnerCard({
    super.key,
    this.ownerId = '',
    this.name = 'Owner',
    this.title = 'Verified Owner',
    this.phone = '+91 98222 11111',
    this.property,
  });

  final String ownerId;
  final String name;
  final String title;
  final String phone;
  final PropertyModel? property;

  @override
  Widget build(BuildContext context) {
    void openOwnerProfile() {
      Get.to(
        () => OwnerProfileScreen(
          ownerId: ownerId,
          ownerName: name,
          ownerPhone: phone,
          property: property,
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: openOwnerProfile,
            child: const CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFFEDEAFD),
              child: Icon(Icons.person_outline, color: AppColors.button, size: 22),
            ),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: GestureDetector(
              onTap: openOwnerProfile,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: AppSizes.fontSizeSm,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                      color: AppColors.primaryTextColor,
                    ),
                  ),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppSizes.fontSizeXs - 1,
                      color: AppColors.secondaryTextColor,
                      fontFamily: 'poppins',
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: const BoxDecoration(
                color: Color(0xFFEDEAFD),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chat_bubble_outline, color: AppColors.button, size: 18),
            ),
            onPressed: () => AppContactPreview.show(name: name, phoneNumber: phone),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: const BoxDecoration(
                color: Color(0xFFEDEAFD),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.phone_outlined, color: AppColors.button, size: 18),
            ),
            onPressed: () => AppContactPreview.show(name: name, phoneNumber: phone),
          ),
        ],
      ),
    );
  }
}
