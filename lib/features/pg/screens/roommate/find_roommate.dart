import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/commons/widgets/floating_action_button/floating_action_button.dart';
import 'package:renteasy_app/features/pg/controllers/roommate_controller.dart';
import 'package:renteasy_app/features/pg/screens/roommate/widgets/roommate_filter_card.dart';
import 'package:renteasy_app/features/pg/screens/roommate/widgets/roommate_match_card.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class FindRoommateScreen extends StatelessWidget {
  const FindRoommateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RoommateController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find Roommate',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Connect with verified RentEasy tenants',
              style: TextStyle(
                fontSize: 12.0,
                color: AppColors.secondaryTextColor,
                fontFamily: 'poppins',
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search & Gender Filter Card
              const RoommateFilterCard(),
              const SizedBox(height: 20.0),

              // Available Roommates Heading
              Obx(
                () => Text(
                  'Available Roommates (${controller.filteredRoommates.length})',
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                    color: AppColors.primaryTextColor,
                  ),
                ),
              ),
              const SizedBox(height: 12.0),

              // Live Roommate Cards from Firestore `users`
              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 32.0),
                      child: CircularProgressIndicator(color: AppColors.button),
                    ),
                  );
                }

                final list = controller.filteredRoommates;
                if (list.isEmpty) {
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
                        'No matching roommates found.',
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
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14.0),
                  itemBuilder: (context, index) => RoommateMatchCard(user: list[index]),
                );
              }),
              const SizedBox(height: 32.0),
            ],
          ),
        ),
      ),
      floatingActionButton: const RFloatingActionButton(heroTag: 'roommate_fab'),
    );
  }
}
