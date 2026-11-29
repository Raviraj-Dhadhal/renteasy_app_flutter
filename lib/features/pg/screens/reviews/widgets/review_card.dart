import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/review_controller.dart';
import 'package:renteasy_app/features/pg/models/review_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
  });

  final ReviewModel review;

  @override
  Widget build(BuildContext context) {
    final controller = ReviewController.instance;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Avatar, Name & Stars
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFFEDEAFD),
                child: Text(
                  review.userName.isNotEmpty ? review.userName[0].toUpperCase() : 'U',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.button,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: const TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    Text(
                      review.timeAgo,
                      style: const TextStyle(
                        fontSize: 10.0,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    color: index < review.rating ? const Color(0xFFF59E0B) : const Color(0xFFE5E7EB),
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10.0),

          // Comment
          Text(
            review.comment,
            style: const TextStyle(
              fontSize: 12.0,
              height: 1.4,
              color: AppColors.primaryTextColor,
              fontFamily: 'poppins',
            ),
          ),

          // Optional Attached Photo
          if (review.attachedImage.isNotEmpty) ...[
            const SizedBox(height: 10.0),
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.asset(
                review.attachedImage,
                height: 110,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ],
          const SizedBox(height: 10.0),

          // Footer: Helpful count
          Obx(() {
            final isLiked = controller.likedReviewIds.contains(review.reviewId);
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => controller.toggleHelpful(review),
                  child: Row(
                    children: [
                      Icon(
                        isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        size: 14,
                        color: isLiked ? AppColors.button : AppColors.secondaryTextColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Helpful (${review.helpfulCount})',
                        style: TextStyle(
                          fontSize: 11.0,
                          fontFamily: 'poppins',
                          fontWeight: isLiked ? FontWeight.bold : FontWeight.normal,
                          color: isLiked ? AppColors.button : AppColors.secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
