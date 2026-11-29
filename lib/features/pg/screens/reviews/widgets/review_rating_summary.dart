import 'package:flutter/material.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class ReviewRatingSummary extends StatelessWidget {
  const ReviewRatingSummary({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.star5 = 0.0,
    this.star4 = 0.0,
    this.star3 = 0.0,
    this.star2 = 0.0,
    this.star1 = 0.0,
  });

  final String rating;
  final String reviewCount;
  final double star5;
  final double star4;
  final double star3;
  final double star2;
  final double star1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Row(
        children: [
          // Left Rating Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            decoration: BoxDecoration(
              color: const Color(0xFFEDEAFD),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style: const TextStyle(
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.button,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.star, color: AppColors.button, size: 20),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '$reviewCount Reviews',
                  style: const TextStyle(
                    fontSize: 10.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondaryTextColor,
                    fontFamily: 'poppins',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16.0),

          // Right Breakdown Bars
          Expanded(
            child: Column(
              children: [
                _buildStarRow(5, star5),
                const SizedBox(height: 4),
                _buildStarRow(4, star4),
                const SizedBox(height: 4),
                _buildStarRow(3, star3),
                const SizedBox(height: 4),
                _buildStarRow(2, star2),
                const SizedBox(height: 4),
                _buildStarRow(1, star1),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarRow(int starCount, double progress) {
    return Row(
      children: [
        Text(
          '$starCount',
          style: const TextStyle(
            fontSize: 10.0,
            color: AppColors.secondaryTextColor,
            fontWeight: FontWeight.w600,
            fontFamily: 'poppins',
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4.0),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: const Color(0xFFE5E5F0),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.button),
            ),
          ),
        ),
      ],
    );
  }
}
