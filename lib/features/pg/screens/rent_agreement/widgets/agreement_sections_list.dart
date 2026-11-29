import 'package:flutter/material.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class AgreementSectionsList extends StatelessWidget {
  const AgreementSectionsList({
    super.key,
    this.ownerName = 'Owner',
    this.ownerPhone = '',
    this.monthlyRent = '₹0',
    this.maintenance = '₹0',
    this.duration = '11 Months',
  });

  final String ownerName;
  final String ownerPhone;
  final String monthlyRent;
  final String maintenance;
  final String duration;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Common PG Rules & Terms',
          style: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            fontFamily: 'poppins',
            color: AppColors.primaryTextColor,
          ),
        ),
        const SizedBox(height: 10.0),
        _buildSectionTile(
          icon: Icons.shield_outlined,
          iconBg: const Color(0xFFEDEAFD),
          iconColor: AppColors.button,
          title: 'Owner Details',
          subtitle: '$ownerName${ownerPhone.isNotEmpty ? ' • $ownerPhone' : ''}',
        ),
        const SizedBox(height: 10.0),
        _buildSectionTile(
          icon: Icons.calendar_today_outlined,
          iconBg: const Color(0xFFDBEAFE),
          iconColor: const Color(0xFF2563EB),
          title: 'Monthly Rent & Due Date',
          subtitle: '$monthlyRent/mo + $maintenance maintenance due by the 5th of every month.',
        ),
        const SizedBox(height: 10.0),
        _buildSectionTile(
          icon: Icons.gavel_outlined,
          iconBg: const Color(0xFFFEF3C7),
          iconColor: const Color(0xFFD97706),
          title: 'Stay Duration & Notice Period',
          subtitle: 'Agreement term: $duration. Minimum 30 days prior notice required before vacating.',
        ),
        const SizedBox(height: 10.0),
        _buildSectionTile(
          icon: Icons.home_work_outlined,
          iconBg: const Color(0xFFF3F4F6),
          iconColor: const Color(0xFF4B5563),
          title: 'House Rules',
          subtitle: 'Maintain cleanliness, no loud noise after 10 PM, and prior owner approval for overnight guests.',
        ),
        const SizedBox(height: 10.0),
        _buildSectionTile(
          icon: Icons.build_outlined,
          iconBg: const Color(0xFFE0E7FF),
          iconColor: const Color(0xFF4F46E5),
          title: 'Security Deposit & Damages',
          subtitle: 'Refundable upon move-out after deducting any unpaid bills or property damages.',
        ),
      ],
    );
  }

  Widget _buildSectionTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryTextColor,
                    fontFamily: 'poppins',
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.0,
                    height: 1.35,
                    color: AppColors.secondaryTextColor,
                    fontFamily: 'poppins',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
