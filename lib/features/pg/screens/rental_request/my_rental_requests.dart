import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/rental_request/rental_request_repository.dart';
import 'package:renteasy_app/features/pg/models/rental_request_model.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class MyRentalRequestsScreen extends StatelessWidget {
  const MyRentalRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = Get.isRegistered<RentalRequestRepository>()
        ? RentalRequestRepository.instance
        : Get.put(RentalRequestRepository());
    final uid = AuthenticationRepository.instance.authUser?.uid ?? '';

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: 'My Rental Requests',
      ),
      body: uid.isEmpty
          ? const Center(child: Text('Please log in to view your rental requests.'))
          : StreamBuilder<List<RentalRequestModel>>(
              stream: repo.streamTenantRentalRequests(uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: AppColors.button));
                }

                final requests = snapshot.data ?? [];
                if (requests.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSizes.defaultSpace),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.assignment_outlined, size: 64, color: AppColors.button),
                          SizedBox(height: 16),
                          Text(
                            'No Rental Requests Yet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'poppins',
                              color: AppColors.primaryTextColor,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Tap Request Rental on any PG or flat to apply.',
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
                  itemCount: requests.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14.0),
                  itemBuilder: (context, index) => _buildRequestCard(requests[index]),
                );
              },
            ),
    );
  }

  Widget _buildRequestCard(RentalRequestModel request) {
    final status = request.status.toLowerCase();
    final Color statusColor = status == 'approved'
        ? const Color(0xFF16A34A)
        : status == 'rejected'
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
                  request.propertyImage,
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
                      request.propertyTitle.isNotEmpty ? request.propertyTitle : 'Property Request',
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
                      request.propertyLocation,
                      style: const TextStyle(
                        fontSize: 11.0,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                        if (request.propertyPrice.isNotEmpty)
                          Text(
                            request.propertyPrice,
                            style: const TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.bold,
                              color: AppColors.button,
                              fontFamily: 'poppins',
                            ),
                          ),
                      ],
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
              _buildInfoChip(Icons.calendar_today_outlined, 'Move-in: ${request.moveInDate}'),
              _buildInfoChip(Icons.schedule_outlined, request.rentalDuration),
              _buildInfoChip(Icons.people_outline, request.occupants),
            ],
          ),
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
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
      ],
    );
  }
}
