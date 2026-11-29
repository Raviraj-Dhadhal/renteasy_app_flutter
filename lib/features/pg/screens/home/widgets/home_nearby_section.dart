import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/property_cards/property_card_horizontal.dart';
import 'package:renteasy_app/commons/widgets/texts/section_heading.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/screens/property_details/property_details.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/helpers/map_helper.dart';

class HomeNearbySection extends StatelessWidget {
  const HomeNearbySection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PropertyController());

    return Column(
      children: [
        RSectionHeading(
          title: 'Nearby You',
          buttonTitle: 'View Map',
          onPressed: () => AppMapHelper.openGoogleMaps(),
        ),
        const SizedBox(height: 12.0),

        Obx(() {
          if (controller.isLoading.value) {
            return const SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator(color: AppColors.button)),
            );
          }

          final nearby = controller.nearbyProperties;
          if (nearby.isEmpty) {
            return const SizedBox.shrink();
          }

          return SizedBox(
            height: 104,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: nearby.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12.0),
              itemBuilder: (context, index) {
                final prop = nearby[index];
                return RPropertyCardHorizontal(
                  image: prop.heroImage,
                  title: prop.title,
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
          );
        }),
      ],
    );
  }
}
