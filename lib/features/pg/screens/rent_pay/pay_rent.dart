import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/controllers/pay_rent_controller.dart';
import 'package:renteasy_app/features/pg/screens/rent_pay/widgets/pay_rent_bill_details.dart';
import 'package:renteasy_app/features/pg/screens/rent_pay/widgets/pay_rent_methods.dart';
import 'package:renteasy_app/features/pg/screens/rent_pay/widgets/pay_rent_promo_code.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';
import 'package:renteasy_app/utilities/popups/upi_payment_preview_dialog.dart';

class PayRentScreen extends StatelessWidget {
  const PayRentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PayRentController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pay Rent',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Secure and hassle-free rent payment',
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

        final prop = controller.approvedProperty.value;
        if (prop == null) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(AppSizes.defaultSpace),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.account_balance_wallet_outlined, size: 64, color: AppColors.button),
                  SizedBox(height: 16),
                  Text(
                    'No Active Rent Due',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                      color: AppColors.primaryTextColor,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'You have not been approved for any PG yet. Once an owner approves your rental request, your monthly rent bill will appear here.',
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

        final totalFormatted = controller.formatAmount(controller.totalPayable);

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Approved PG Summary Card (read-only)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    color: AppColors.propertyContainerBG,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: const Color(0xFFEBEBF5)),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.asset(
                          prop.heroImage,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 56,
                            height: 56,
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
                              prop.title,
                              style: const TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'poppins',
                                color: AppColors.primaryTextColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${prop.location} • Owner: ${prop.ownerName}',
                              style: const TextStyle(
                                fontSize: 11.0,
                                color: AppColors.secondaryTextColor,
                                fontFamily: 'poppins',
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),

                // Dynamic Bill Details Card from Firebase
                PayRentBillDetails(
                  monthlyRent: controller.formatAmount(controller.monthlyRent),
                  maintenance: controller.formatAmount(controller.maintenance),
                  securityDeposit: '₹0.00',
                  discount: controller.discountAmount > 0
                      ? '-${controller.formatAmount(controller.discountAmount)}'
                      : '₹0.00',
                  subtotal: controller.formatAmount(controller.discountedSubtotal),
                ),
                const SizedBox(height: 18.0),

                // Payment Method (UPI only)
                const PayRentMethods(),
                const SizedBox(height: 18.0),

                // Promo Code Box
                const PayRentPromoCode(),
                const SizedBox(height: 18.0),

                // Fee Breakdown
                _buildFeeRow('Transaction fee', controller.formatAmount(controller.transactionFee)),
                const SizedBox(height: 6.0),
                _buildFeeRow('GST / Taxes', controller.formatAmount(controller.gstTax)),
                const SizedBox(height: 12.0),
                const Divider(color: Color(0xFFEBEBF5), height: 1.0),
                const SizedBox(height: 10.0),

                // Final Amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Final Payable Amount',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    Text(
                      totalFormatted,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.button,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14.0),

                // Security Guarantee
                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(14.0),
                    border: Border.all(color: const Color(0xFFDCFCE7)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.verified_user_outlined, color: Color(0xFF16A34A), size: 18),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Your payment is protected with end-to-end encryption.',
                          style: TextStyle(
                            fontSize: 11.0,
                            color: Color(0xFF15803D),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'poppins',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32.0),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        if (controller.approvedProperty.value == null) return const SizedBox.shrink();
        final totalFormatted = controller.formatAmount(controller.totalPayable);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Payable',
                      style: TextStyle(
                        fontSize: 11.0,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                    Text(
                      totalFormatted,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () => AppUpiPaymentPreview.show(amount: totalFormatted),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
                    padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 12.0),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Pay Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildFeeRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.0,
            color: AppColors.secondaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.0,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
      ],
    );
  }
}
