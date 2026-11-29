import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/pay_rent_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class PayRentPromoCode extends StatelessWidget {
  const PayRentPromoCode({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PayRentController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PROMO CODE',
          style: TextStyle(
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.6,
            color: AppColors.secondaryTextColor,
            fontFamily: 'poppins',
          ),
        ),
        const SizedBox(height: 8.0),
        Container(
          padding: const EdgeInsets.all(4.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(color: const Color(0xFFE2E2EA)),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller.promoController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    hintText: 'Enter coupon code (e.g. RENT10)',
                    hintStyle: TextStyle(
                      fontSize: 12.0,
                      color: Color(0xFF9E9EAF),
                      fontFamily: 'poppins',
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 8.0),
                  ),
                ),
              ),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isApplyingCoupon.value
                      ? null
                      : () => controller.applyPromoCode(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
                    elevation: 0,
                  ),
                  child: Text(
                    controller.isApplyingCoupon.value ? '...' : 'Apply',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (controller.appliedCouponCode.value.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Applied: ${controller.appliedCouponCode.value} (${controller.discountPercent.value.toStringAsFixed(0)}% OFF)',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF16A34A),
                    fontFamily: 'poppins',
                  ),
                ),
                GestureDetector(
                  onTap: controller.removePromoCode,
                  child: const Text(
                    'Remove',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
