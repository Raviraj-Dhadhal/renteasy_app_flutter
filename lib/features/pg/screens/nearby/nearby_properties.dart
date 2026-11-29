import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/screens/nearby/widgets/nearby_location_badge.dart';
import 'package:renteasy_app/features/pg/screens/nearby/widgets/nearby_property_tile.dart';
import 'package:renteasy_app/features/pg/screens/property_details/property_details.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class NearbyPropertiesScreen extends StatelessWidget {
  const NearbyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PropertyController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'Nearby You',
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.button));
        }

        final nearby = controller.nearbyProperties;
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NearbyLocationBadge(),
                const SizedBox(height: 18.0),
                if (nearby.isEmpty)
                  const Center(
                    child: Text(
                      'No nearby properties found.',
                      style: TextStyle(color: AppColors.secondaryTextColor),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: nearby.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12.0),
                    itemBuilder: (context, index) {
                      final prop = nearby[index];
                      return NearbyPropertyTile(
                        image: prop.heroImage,
                        title: prop.title,
                        distance: prop.propertyType,
                        location: prop.location,
                        price: prop.formattedPrice,
                        rating: prop.rating.toStringAsFixed(1),
                        onTap: () => Get.to(() => PropertyDetailsScreen(
                              title: prop.title,
                              location: prop.location,
                              price: prop.formattedPrice,
                              rating: prop.rating.toStringAsFixed(1),
                              unitType: prop.propertyType,
                              image: prop.heroImage,
                              property: prop,
                            )),
                      );
                    },
                  ),
                const SizedBox(height: 36.0),
              ],
            ),
          ),
        );
      }),
    );
  }
}
