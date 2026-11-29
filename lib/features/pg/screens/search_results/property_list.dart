import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/commons/widgets/floating_action_button/floating_action_button.dart';
import 'package:renteasy_app/commons/widgets/property_cards/property_card_vertical.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/controllers/search_filter_controller.dart';
import 'package:renteasy_app/features/pg/screens/filter/filter.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/helpers/map_helper.dart';

class PropertyListScreen extends StatelessWidget {
  const PropertyListScreen({super.key, this.searchQuery = 'All'});

  final String searchQuery;

  @override
  Widget build(BuildContext context) {
    final propertyController = Get.put(PropertyController());
    final filterController = Get.put(SearchFilterController());

    // Set query if navigated from category chip / city card
    if (searchQuery != 'Filtered Properties') {
      filterController.searchQuery.value = searchQuery;
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        titleText: searchQuery,
        trailing: IconButton(
          icon: const Icon(Icons.tune, color: AppColors.button),
          onPressed: () => Get.to(() => const FilterScreen()),
        ),
      ),
      body: Obx(() {
        if (propertyController.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.button));
        }

        final results = filterController.filteredProperties;

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Results Count & Sort Dropdown
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${results.length} properties found',
                      style: TextStyle(
                        fontSize: AppSizes.fontSizeSm,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                    DropdownButton<String>(
                      value: filterController.selectedSortOption.value,
                      underline: const SizedBox(),
                      icon: const Icon(Icons.sort, size: 18, color: AppColors.button),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.button,
                        fontFamily: 'poppins',
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Price: Low to High', child: Text('Price: Low to High')),
                        DropdownMenuItem(value: 'Price: High to Low', child: Text('Price: High to Low')),
                        DropdownMenuItem(value: 'Highest Rating', child: Text('Highest Rating')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          filterController.selectedSortOption.value = val;
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),

                if (results.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.0),
                    child: Center(
                      child: Text(
                        'No matching properties found.',
                        style: TextStyle(color: AppColors.secondaryTextColor),
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16.0),
                    itemBuilder: (context, index) {
                      final prop = results[index];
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
                  ),
                const SizedBox(height: 24.0),
              ],
            ),
          ),
        );
      }),
      floatingActionButton: RFloatingActionButton(
        heroTag: 'search_results_fab',
        onPressed: () => AppMapHelper.openGoogleMaps(query: searchQuery),
      ),
    );
  }
}
