import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/commons/widgets/property_cards/property_card_vertical.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class FeaturedPropertiesScreen extends StatelessWidget {
  const FeaturedPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PropertyController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Featured Properties',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Handpicked homes recommended for you',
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
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.button));
        }

        final featured = controller.featuredProperties;
        if (featured.isEmpty) {
          return const Center(
            child: Text(
              'No featured properties available.',
              style: TextStyle(color: AppColors.secondaryTextColor),
            ),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.all(AppSizes.md),
          itemCount: featured.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16.0),
          itemBuilder: (context, index) {
            final prop = featured[index];
            return RPropertyCardVertical(
              image: prop.heroImage,
              title: prop.title,
              location: prop.location,
              price: prop.formattedPrice,
              rating: prop.rating.toStringAsFixed(1),
              isFeatured: prop.isFeatured,
              tags: prop.amenities.take(3).toList(),
              property: prop,
            );
          },
        );
      }),
    );
  }
}
