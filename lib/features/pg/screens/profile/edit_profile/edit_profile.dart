import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/formatters/formatters.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  late final TextEditingController cityController;
  late final TextEditingController dobController;
  String selectedGender = 'Male';

  @override
  void initState() {
    super.initState();
    final user = UserController.instance.user.value;
    nameController = TextEditingController(text: user.fullName);
    emailController = TextEditingController(text: user.email);
    phoneController = TextEditingController(text: user.phoneNumber);
    cityController = TextEditingController(text: user.city);
    dobController = TextEditingController(text: user.dob);
    selectedGender = (user.gender == 'Female') ? 'Female' : 'Male';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    dobController.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dobController.text = AppFormatter.formatDate(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        titleText: 'Edit Profile',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.md),
        child: Column(
          children: [
            // Avatar (tappable to pick & save local profile picture)
            Obx(() {
              final pic = UserController.instance.user.value.profilePicture;
              final ImageProvider? avatarImage = pic.startsWith('http')
                  ? NetworkImage(pic)
                  : (pic.isNotEmpty && File(pic).existsSync())
                      ? FileImage(File(pic))
                      : null;

              return Center(
                child: GestureDetector(
                  onTap: () => UserController.instance.uploadLocalProfilePicture(),
                  child: Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.button, width: 2.5),
                        ),
                        padding: const EdgeInsets.all(3.0),
                        child: CircleAvatar(
                          backgroundColor: const Color(0xFFEDEAFD),
                          backgroundImage: avatarImage,
                          child: avatarImage == null
                              ? const Icon(Icons.person_outline, size: 46, color: AppColors.button)
                              : null,
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: AppColors.button,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 15),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24.0),

            // Form Inputs Container
            Container(
              padding: const EdgeInsets.all(18.0),
              decoration: BoxDecoration(
                color: AppColors.propertyContainerBG,
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: const Color(0xFFEBEBF5)),
              ),
              child: Column(
                children: [
                  _buildEditField(
                    label: 'FULL NAME',
                    controller: nameController,
                    icon: Icons.person_outline_rounded,
                  ),
                  const SizedBox(height: 16.0),
                  _buildEditField(
                    label: 'EMAIL',
                    controller: emailController,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    readOnly: true,
                  ),
                  const SizedBox(height: 16.0),
                  _buildEditField(
                    label: 'PHONE',
                    controller: phoneController,
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16.0),
                  _buildEditField(
                    label: 'CITY / LOCATION',
                    controller: cityController,
                    icon: Icons.location_on_outlined,
                  ),
                  const SizedBox(height: 16.0),

                  // Gender (Strictly 2 options: Male / Female)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'GENDER',
                        style: TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondaryTextColor,
                          fontFamily: 'poppins',
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      DropdownButtonFormField<String>(
                        value: selectedGender,
                        items: const [
                          DropdownMenuItem(value: 'Male', child: Text('Male')),
                          DropdownMenuItem(value: 'Female', child: Text('Female')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => selectedGender = val);
                        },
                        style: const TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'poppins',
                          color: AppColors.primaryTextColor,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.person_outline, color: AppColors.button, size: 20),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(color: Color(0xFFEBEBF5)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(color: Color(0xFFEBEBF5)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(color: AppColors.button, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),

                  // Date of Birth (Calendar Picker, NO keyboard)
                  _buildEditField(
                    label: 'DATE OF BIRTH',
                    controller: dobController,
                    icon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: _pickDob,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28.0),

            // Save Changes Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => UserController.instance.updateUserProfile(
                  fullName: nameController.text,
                  phoneNumber: phoneController.text,
                  city: cityController.text,
                  gender: selectedGender,
                  dob: dobController.text,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }

  Widget _buildEditField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
            color: AppColors.secondaryTextColor,
            fontFamily: 'poppins',
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6.0),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          style: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            fontFamily: 'poppins',
            color: AppColors.primaryTextColor,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(icon, color: AppColors.button, size: 20),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: const BorderSide(color: Color(0xFFEBEBF5)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: const BorderSide(color: Color(0xFFEBEBF5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: const BorderSide(color: AppColors.button, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
