import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/visit/visit_repository.dart';
import 'package:renteasy_app/features/pg/models/visit_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class MyVisitsScreen extends StatelessWidget {
  const MyVisitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final visitRepo = Get.isRegistered<VisitRepository>()
        ? VisitRepository.instance
        : Get.put(VisitRepository());
    final uid = AuthenticationRepository.instance.authUser?.uid ?? '';

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'My Booked Visits',
      ),
      body: uid.isEmpty
          ? const Center(child: Text('Please log in to view your booked visits.'))
          : StreamBuilder<List<VisitModel>>(
              stream: visitRepo.streamTenantVisits(uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: AppColors.button));
                }

                final visits = snapshot.data ?? [];
                if (visits.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSizes.defaultSpace),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month_outlined, size: 64, color: AppColors.button),
                          SizedBox(height: 16),
                          Text(
                            'No Booked Visits Yet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'poppins',
                              color: AppColors.primaryTextColor,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Tap Book Visit on any PG or flat to schedule a visit.',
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
                  itemCount: visits.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14.0),
                  itemBuilder: (context, index) {
                    final visit = visits[index];
                    return _buildVisitCard(visit, visitRepo);
                  },
                );
              },
            ),
    );
  }

  Widget _buildVisitCard(VisitModel visit, VisitRepository visitRepo) {
    final status = visit.status.toLowerCase();
    final Color statusColor = status == 'approved'
        ? const Color(0xFF16A34A)
        : status == 'cancelled'
            ? AppColors.error
            : const Color(0xFFD97706);

    return Container(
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
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.asset(
                  visit.propertyImage,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 64,
                    height: 64,
                    color: const Color(0xFFEFF2FE),
                    child: const Icon(Icons.home, color: AppColors.button),
                  ),
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visit.propertyTitle,
                      style: const TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      visit.propertyLocation,
                      style: const TextStyle(
                        fontSize: 11.0,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6.0),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        status.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          const Divider(color: Color(0xFFEBEBF5), height: 1.0),
          const SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoChip(Icons.calendar_today_outlined, visit.visitDate),
              _buildInfoChip(Icons.access_time, visit.timeSlot),
              _buildInfoChip(Icons.flag_outlined, visit.purpose),
            ],
          ),
          if (status == 'pending') ...[
            const SizedBox(height: 12.0),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () async {
                  await visitRepo.cancelVisit(visit.visitId);
                  AppLoaders.successSnackBar(
                    title: 'Visit Cancelled',
                    message: 'Your visit for ${visit.propertyTitle} has been cancelled.',
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                ),
                child: const Text(
                  'Cancel Visit',
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.button),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.0,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
      ],
    );
  }
}
