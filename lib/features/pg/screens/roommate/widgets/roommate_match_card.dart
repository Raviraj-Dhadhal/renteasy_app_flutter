import 'dart:io';
import 'package:flutter/material.dart';
import 'package:renteasy_app/features/authentication/models/user_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/popups/contact_preview_dialog.dart';

class RoommateMatchCard extends StatelessWidget {
  const RoommateMatchCard({
    super.key,
    required this.user,
  });

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final pic = user.profilePicture;
    final ImageProvider? avatarImage = pic.startsWith('http')
        ? NetworkImage(pic)
        : (pic.isNotEmpty && File(pic).existsSync())
            ? FileImage(File(pic))
            : null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFFEDEAFD),
                backgroundImage: avatarImage,
                child: avatarImage == null
                    ? const Icon(Icons.person_outline, color: AppColors.button, size: 26)
                    : null,
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.fullName,
                      style: const TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 13, color: AppColors.secondaryTextColor),
                        const SizedBox(width: 3),
                        Text(
                          user.city.isNotEmpty ? user.city : 'City not specified',
                          style: const TextStyle(
                            fontSize: 11.0,
                            color: AppColors.secondaryTextColor,
                            fontFamily: 'poppins',
                          ),
                        ),
                      ],
                    ),
                    if (user.gender.isNotEmpty) ...[
                      const SizedBox(height: 2.0),
                      Row(
                        children: [
                          const Icon(Icons.person_outline, size: 13, color: AppColors.secondaryTextColor),
                          const SizedBox(width: 3),
                          Text(
                            user.gender,
                            style: const TextStyle(
                              fontSize: 11.0,
                              color: AppColors.secondaryTextColor,
                              fontFamily: 'poppins',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDEAFD),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: const Text(
                  'Tenant',
                  style: TextStyle(
                    fontSize: 10.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                    color: AppColors.button,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14.0),
          const Divider(color: Color(0xFFEBEBF5), height: 1.0),
          const SizedBox(height: 12.0),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 10.0,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                    Text(
                      user.email.isNotEmpty ? user.email : 'Not provided',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryTextColor,
                        fontFamily: 'poppins',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => AppContactPreview.show(
                  name: user.fullName,
                  phoneNumber: user.phoneNumber.isNotEmpty ? user.phoneNumber : 'Not provided',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
                  padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
                  elevation: 0,
                ),
                child: const Text(
                  'Start Chatting',
                  style: TextStyle(
                    color: Colors.white,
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
