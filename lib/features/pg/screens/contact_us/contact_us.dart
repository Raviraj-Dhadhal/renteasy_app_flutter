import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/support/support_repository.dart';
import 'package:renteasy_app/features/pg/models/support_ticket_model.dart';
import 'package:renteasy_app/features/pg/screens/contact_us/widgets/contact_info_tiles.dart';
import 'package:renteasy_app/features/pg/screens/contact_us/widgets/contact_message_form.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supportRepo = Get.isRegistered<SupportRepository>()
        ? SupportRepository.instance
        : Get.put(SupportRepository());
    final uid = AuthenticationRepository.instance.authUser?.uid ?? '';

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Us',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Get in touch with our support team',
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
              // Contact Info Tiles (Email, Phone, Address)
              const ContactInfoTiles(),
              SizedBox(height: AppSizes.spaceBtwSections),

              // Message Form
              const ContactMessageForm(),
              SizedBox(height: AppSizes.spaceBtwSections),

              // User's Submitted Support Requests
              Text(
                'My Support Requests',
                style: TextStyle(
                  fontSize: AppSizes.fontSizeMd + 1,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'poppins',
                  color: AppColors.primaryTextColor,
                ),
              ),
              const SizedBox(height: 12.0),
              StreamBuilder<List<SupportTicketModel>>(
                stream: supportRepo.streamUserTickets(uid),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(color: AppColors.button),
                      ),
                    );
                  }

                  final tickets = snapshot.data ?? [];
                  if (tickets.isEmpty) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.propertyContainerBG,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: const Color(0xFFEBEBF5)),
                      ),
                      child: const Text(
                        'No support requests submitted yet.',
                        style: TextStyle(
                          fontSize: 12.0,
                          color: AppColors.secondaryTextColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: tickets.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10.0),
                    itemBuilder: (context, index) {
                      final ticket = tickets[index];
                      final status = ticket.status.toLowerCase();
                      final isResolved = status == 'resolved' || status == 'closed';
                      final statusColor = isResolved ? const Color(0xFF16A34A) : const Color(0xFFD97706);

                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14.0),
                        decoration: BoxDecoration(
                          color: AppColors.propertyContainerBG,
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(color: const Color(0xFFEBEBF5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    ticket.subject,
                                    style: const TextStyle(
                                      fontSize: 13.0,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryTextColor,
                                      fontFamily: 'poppins',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Text(
                                    isResolved ? 'RESOLVED' : 'PENDING',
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
                            const SizedBox(height: 6.0),
                            Text(
                              ticket.message,
                              style: const TextStyle(
                                fontSize: 12.0,
                                color: AppColors.secondaryTextColor,
                                fontFamily: 'poppins',
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 36.0),
            ],
          ),
        ),
      ),
    );
  }
}
