import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/controllers/review_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/features/pg/screens/book_visit/book_visit.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/widgets/owner_contact_card.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/widgets/owner_header_card.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/widgets/owner_listed_properties.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/widgets/owner_review_card.dart';
import 'package:renteasy_app/features/pg/screens/owner_profile/widgets/owner_stats_row.dart';
import 'package:renteasy_app/features/pg/screens/rental_request/rental_request_form.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class OwnerProfileScreen extends StatelessWidget {
  const OwnerProfileScreen({
    super.key,
    this.ownerId = '',
    this.ownerName = 'Owner',
    this.ownerPhone = '+91 98222 11111',
    this.property,
  });

  final String ownerId;
  final String ownerName;
  final String ownerPhone;
  final PropertyModel? property;

  @override
  Widget build(BuildContext context) {
    final propertyController = PropertyController.instance;
    final reviewController = Get.isRegistered<ReviewController>()
        ? ReviewController.instance
        : Get.put(ReviewController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'Owner Profile',
      ),
      body: Obx(() {
        final ownerProperties = ownerId.isNotEmpty
            ? propertyController.allProperties.where((p) => p.ownerId == ownerId).toList()
            : propertyController.allProperties.toList();

        final activeCount = ownerProperties
            .where((p) => p.availability.toLowerCase() == 'available')
            .length;

        final ratingText = reviewController.reviews.isNotEmpty
            ? reviewController.averageRating
            : (property?.rating.toStringAsFixed(1) ?? '4.8');
        final reviewCountText = '${reviewController.reviewCount}';

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header & verified avatar
                OwnerHeaderCard(
                  name: ownerName,
                  phone: ownerPhone,
                  rating: ratingText,
                  reviewCount: reviewCountText,
                ),
                const SizedBox(height: 20.0),

                // 3 Stats circles
                OwnerStatsRow(
                  totalProperties: '${ownerProperties.length}',
                  activeListings: '$activeCount',
                  locationsCount: '${ownerProperties.map((e) => e.location).toSet().length}',
                ),
                const SizedBox(height: 20.0),

                // Bio & Contact Details
                OwnerContactCard(
                  name: ownerName,
                  phone: ownerPhone,
                  email: ownerId.isNotEmpty ? '$ownerId@renteasy.com' : 'owner@renteasy.com',
                  location: property?.location ?? 'Gujarat',
                ),
                const SizedBox(height: 20.0),

                // Listed Properties from Firebase
                OwnerListedProperties(
                  ownerName: ownerName,
                  properties: ownerProperties,
                ),
                const SizedBox(height: 20.0),

                // Live Review from Firebase
                if (reviewController.reviews.isNotEmpty)
                  OwnerReviewCard(
                    initials: reviewController.reviews.first.userName.isNotEmpty
                        ? reviewController.reviews.first.userName[0].toUpperCase()
                        : 'U',
                    name: reviewController.reviews.first.userName,
                    rating: reviewController.reviews.first.rating,
                    review: reviewController.reviews.first.comment,
                  )
                else
                  const OwnerReviewCard(
                    initials: 'RE',
                    name: 'Verified Tenant',
                    rating: 5,
                    review: 'Responsive owner with well-maintained PG & rental listings.',
                  ),
                const SizedBox(height: 28.0),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Get.to(() => BookVisitScreen(
                        propertyId: property?.propertyId ?? '',
                        ownerId: ownerId,
                        propertyTitle: property?.title ?? ownerName,
                        propertyLocation: property?.location ?? 'Gujarat',
                        propertyPrice: property?.formattedPrice ?? '₹15,000',
                        propertyImage: property?.heroImage ?? images.propertyHome1,
                      )),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38384E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
                    padding: const EdgeInsets.symmetric(vertical: 13.0),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Book Visit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Get.to(() => RentalRequestFormScreen(
                        propertyId: property?.propertyId ?? '',
                        ownerId: ownerId,
                        propertyTitle: property?.title ?? ownerName,
                        propertyLocation: property?.location ?? 'Gujarat',
                        propertyPrice: '${property?.formattedPrice ?? '₹15,000'}/mo',
                        propertyImage: property?.heroImage ?? images.propertyHome1,
                        securityDeposit: property != null ? '₹${property!.securityDeposit.round()}' : '₹30,000',
                      )),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
                    padding: const EdgeInsets.symmetric(vertical: 13.0),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Request Rental',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
