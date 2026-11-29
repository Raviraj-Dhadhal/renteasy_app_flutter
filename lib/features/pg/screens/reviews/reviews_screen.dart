import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/controllers/review_controller.dart';
import 'package:renteasy_app/features/pg/screens/reviews/widgets/review_card.dart';
import 'package:renteasy_app/features/pg/screens/reviews/widgets/review_property_header.dart';
import 'package:renteasy_app/features/pg/screens/reviews/widgets/review_rating_summary.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({
    super.key,
    this.propertyId = '',
    this.propertyTitle = 'Property Reviews',
    this.propertyLocation = 'Gujarat',
    this.propertyImage = images.propertyHome1,
  });

  final String propertyId;
  final String propertyTitle;
  final String propertyLocation;
  final String propertyImage;

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ReviewController>()
        ? ReviewController.instance
        : Get.put(ReviewController());

    // Fallback to first property if opened from Profile menu directly
    final targetPropertyId = propertyId.isNotEmpty
        ? propertyId
        : (Get.isRegistered<PropertyController>() &&
                PropertyController.instance.allProperties.isNotEmpty
            ? PropertyController.instance.allProperties.first.propertyId
            : '');

    if (targetPropertyId.isNotEmpty) {
      controller.listenToPropertyReviews(targetPropertyId);
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'Reviews',
        action: [
          if (targetPropertyId.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.rate_review_outlined, color: AppColors.button),
              onPressed: () => _showAddReviewDialog(context, controller, targetPropertyId),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Property Header Card
              ReviewPropertyHeader(
                title: propertyTitle,
                location: propertyLocation,
                image: propertyImage,
              ),
              const SizedBox(height: 16.0),

              // Live Rating Summary Box
              Obx(
                () => ReviewRatingSummary(
                  rating: controller.averageRating,
                  reviewCount: '${controller.reviewCount}',
                  star5: controller.starProgress(5),
                  star4: controller.starProgress(4),
                  star3: controller.starProgress(3),
                  star2: controller.starProgress(2),
                  star1: controller.starProgress(1),
                ),
              ),
              const SizedBox(height: 16.0),

              // Filter Chips
              Obx(
                () => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: controller.filters.map((filter) {
                      final isSelected = filter == controller.selectedFilter.value;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: GestureDetector(
                          onTap: () => controller.selectedFilter.value = filter,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.button : const Color(0xFFF0F1FA),
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Text(
                              filter,
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: isSelected ? Colors.white : AppColors.secondaryTextColor,
                                fontFamily: 'poppins',
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Live Review Cards from Firestore
              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 32.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final reviews = controller.filteredReviews;
                if (reviews.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: AppColors.propertyContainerBG,
                      borderRadius: BorderRadius.circular(18.0),
                      border: Border.all(color: const Color(0xFFEBEBF5)),
                    ),
                    child: const Center(
                      child: Text(
                        'No reviews yet. Tap the review icon above to add one!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.0,
                          color: AppColors.secondaryTextColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12.0),
                  itemBuilder: (context, index) => ReviewCard(review: reviews[index]),
                );
              }),
              const SizedBox(height: 32.0),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddReviewDialog(BuildContext context, ReviewController controller, String propId) {
    Get.defaultDialog(
      title: 'Write a Review',
      content: Column(
        children: [
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final star = index + 1;
                return IconButton(
                  icon: Icon(
                    Icons.star,
                    color: star <= controller.selectedRating.value
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFFE5E7EB),
                  ),
                  onPressed: () => controller.selectedRating.value = star,
                );
              }),
            ),
          ),
          TextField(
            controller: controller.commentController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Share your experience...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
            ),
          ),
        ],
      ),
      textConfirm: 'Post',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: AppColors.button,
      onConfirm: () => controller.submitReview(propId),
    );
  }
}
