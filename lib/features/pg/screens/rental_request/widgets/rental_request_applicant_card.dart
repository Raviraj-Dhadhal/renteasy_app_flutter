import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/rental_request_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class RentalRequestApplicantCard extends StatelessWidget {
  const RentalRequestApplicantCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RentalRequestController.instance;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Applicant Header
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xFFEDEAFD),
                  child: Icon(Icons.person_outline, color: AppColors.button, size: 24),
                ),
                const SizedBox(width: 14.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.fullName.text.isEmpty ? 'Applicant' : controller.fullName.text,
                        style: const TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'poppins',
                          color: AppColors.primaryTextColor,
                        ),
                      ),
                      const Text(
                        'Individual Applicant',
                        style: TextStyle(
                          fontSize: 11.0,
                          color: AppColors.secondaryTextColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            const Divider(color: Color(0xFFEBEBF5), height: 1.0),
            const SizedBox(height: 14.0),

            // Details Grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDetailItem('MOVE-IN DATE', controller.moveInDate.value),
                _buildDetailItem('DURATION', controller.selectedDuration.value),
              ],
            ),
            const SizedBox(height: 14.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDetailItem('OCCUPANTS', controller.selectedOccupants.value),
                _buildDetailItem(
                  'CONTACT',
                  controller.mobileNumber.text.isEmpty ? 'Not provided' : controller.mobileNumber.text,
                ),
              ],
            ),
            if (controller.messageToOwner.text.trim().isNotEmpty) ...[
              const SizedBox(height: 14.0),
              const Text(
                'PERSONAL MESSAGE',
                style: TextStyle(
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: AppColors.secondaryTextColor,
                  fontFamily: 'poppins',
                ),
              ),
              const SizedBox(height: 6.0),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: const Color(0xFFEBEBF5)),
                ),
                child: Text(
                  '"${controller.messageToOwner.text.trim()}"',
                  style: const TextStyle(
                    fontSize: 12.0,
                    height: 1.4,
                    fontStyle: FontStyle.italic,
                    color: AppColors.primaryTextColor,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            color: AppColors.secondaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.0,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
      ],
    );
  }
}
