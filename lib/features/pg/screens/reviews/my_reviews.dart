import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/review/review_repository.dart';
import 'package:renteasy_app/features/pg/models/review_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewRepo = Get.isRegistered<ReviewRepository>()
        ? ReviewRepository.instance
        : Get.put(ReviewRepository());
    final uid = AuthenticationRepository.instance.authUser?.uid ?? '';

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'My Reviews',
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: reviewRepo.getUserReviews(uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.button));
          }

          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.defaultSpace),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star_border_rounded, size: 64, color: AppColors.button),
                    SizedBox(height: 16),
                    Text(
                      'No Reviews Uploaded Yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Reviews you write on any PG or flat will appear here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(AppSizes.md),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14.0),
            itemBuilder: (context, index) {
              final item = items[index];
              final propertyTitle = item['propertyTitle'] as String;
              final propertyLocation = item['propertyLocation'] as String;
              final review = item['review'] as ReviewModel;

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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                propertyTitle,
                                style: const TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'poppins',
                                  color: AppColors.primaryTextColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (propertyLocation.isNotEmpty)
                                Text(
                                  propertyLocation,
                                  style: const TextStyle(
                                    fontSize: 11.0,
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
                            (i) => Icon(
                              Icons.star,
                              size: 14,
                              color: i < review.rating ? const Color(0xFFF59E0B) : const Color(0xFFE5E7EB),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      review.comment,
                      style: const TextStyle(
                        fontSize: 12.0,
                        height: 1.4,
                        color: AppColors.primaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                    const SizedBox(height: 8.0),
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
              );
            },
          );
        },
      ),
    );
  }
}
