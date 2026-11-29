import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/commons/widgets/floating_action_button/floating_action_button.dart';
import 'package:renteasy_app/features/pg/controllers/wishlist_controller.dart';
import 'package:renteasy_app/features/pg/screens/wishlist/widgets/wishlist_card.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WishlistController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Wishlist',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Your saved properties',
              style: TextStyle(
                fontSize: 12.0,
                color: AppColors.secondaryTextColor,
                fontFamily: 'poppins',
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        final favorites = controller.favoriteProperties;

        if (favorites.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(AppSizes.defaultSpace),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.favorite_border_rounded, size: 64, color: AppColors.button),
                  SizedBox(height: 16),
                  Text(
                    'Your Wishlist is Empty',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                      color: AppColors.primaryTextColor,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the heart icon on any PG or flat to save it here.',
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
          itemCount: favorites.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16.0),
          itemBuilder: (context, index) {
            final prop = favorites[index];
            return WishlistCard(
              image: prop.heroImage,
              title: prop.title,
              location: prop.location,
              price: prop.formattedPrice,
              rating: prop.rating.toStringAsFixed(1),
              reviewCount: '${prop.bedrooms} Bed',
              tags: prop.amenities.take(3).toList(),
              property: prop,
              isFavorite: true,
              onFavoriteTap: () => controller.toggleWishlist(prop.propertyId),
            );
          },
        );
      }),
      floatingActionButton: const RFloatingActionButton(heroTag: 'wishlist_fab'),
    );
  }
}
