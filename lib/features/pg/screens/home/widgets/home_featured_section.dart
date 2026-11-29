import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/property_cards/property_card_vertical.dart';
import 'package:renteasy_app/commons/widgets/texts/section_heading.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/screens/featured/featured_properties.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class HomeFeaturedSection extends StatelessWidget {
  const HomeFeaturedSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PropertyController());

    return Column(
      children: [
        RSectionHeading(
          title: 'Featured Properties',
          buttonTitle: 'See All',
          onPressed: () => Get.to(() => const FeaturedPropertiesScreen()),
        ),
        const SizedBox(height: 12.0),

        Obx(() {
          if (controller.isLoading.value) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 24.0),
              child: Center(child: CircularProgressIndicator(color: AppColors.button)),
            );
          }

          final featured = controller.featuredProperties;
          if (featured.isEmpty) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Text(
                'No featured properties yet. Go to Profile → Upload Sample Properties.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.secondaryTextColor),
              ),
            );
          }

          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: featured.length > 3 ? 3 : featured.length,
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
      ],
    );
  }
}
