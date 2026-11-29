import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/review_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/features/pg/screens/reviews/reviews_screen.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class PropertyDetailReviewsPreview extends StatelessWidget {
  const PropertyDetailReviewsPreview({super.key, this.property});

  final PropertyModel? property;

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ReviewController>()
        ? ReviewController.instance
        : Get.put(ReviewController());

    if (property != null && property!.propertyId.isNotEmpty) {
      controller.listenToPropertyReviews(property!.propertyId);
    }

    void openReviews() {
      Get.to(
        () => ReviewsScreen(
          propertyId: property?.propertyId ?? '',
          propertyTitle: property?.title ?? 'Property Reviews',
          propertyLocation: property?.location ?? 'Gujarat',
          propertyImage: property?.heroImage ?? images.propertyHome1,
        ),
      );
    }

    return Obx(() {
      final reviews = controller.reviews;
      final previewReviews = reviews.take(2).toList();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: openReviews,
                child: Text(
                  'Reviews',
                  style: TextStyle(
                    fontSize: AppSizes.fontSizeMd,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                    color: AppColors.primaryTextColor,
                  ),
                ),
              ),
              GestureDetector(
                onTap: openReviews,
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
                    const SizedBox(width: 4),
                    Text(
                      reviews.isEmpty
                          ? '${property?.rating ?? 4.5} (0)'
                          : '${controller.averageRating} (${controller.reviewCount})',
                      style: TextStyle(
                        fontSize: AppSizes.fontSizeXs,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 18, color: AppColors.secondaryTextColor),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10.0),

          if (previewReviews.isEmpty)
            GestureDetector(
              onTap: openReviews,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: AppColors.propertyContainerBG,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: const Color(0xFFEBEBF5)),
                ),
                child: const Text(
                  'No reviews yet. Tap to view or add a review.',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: AppColors.secondaryTextColor,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
            )
          else
            for (int i = 0; i < previewReviews.length; i++) ...[
              _buildReviewItem(
                name: previewReviews[i].userName,
                rating: previewReviews[i].rating,
                comment: previewReviews[i].comment,
              ),
              if (i < previewReviews.length - 1) const SizedBox(height: 10.0),
            ],
        ],
      );
    });
  }

  Widget _buildReviewItem({required String name, required int rating, required String comment}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.propertyContainerBG,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFEBEBF5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: AppSizes.fontSizeXs,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'poppins',
                  color: AppColors.primaryTextColor,
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    size: 12,
                    color: index < rating ? const Color(0xFFF59E0B) : const Color(0xFFE5E7EB),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4.0),
          Text(
            comment,
            style: TextStyle(
              fontSize: AppSizes.fontSizeXs - 1,
              color: AppColors.secondaryTextColor,
              height: 1.35,
              fontFamily: 'poppins',
            ),
          ),
        ],
      ),
    );
  }
}
