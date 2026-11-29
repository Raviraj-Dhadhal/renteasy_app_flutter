import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/book_visit_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class BookVisitTimeSelector extends StatelessWidget {
  const BookVisitTimeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BookVisitController.instance;

    return Obx(
      () => Row(
        children: controller.timeSlots.map((time) {
          final isSelected = time == controller.selectedTime.value;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: GestureDetector(
                onTap: () => controller.selectedTime.value = time,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.button : Colors.white,
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color: isSelected ? AppColors.button : const Color(0xFFE2E2EA),
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? Colors.white : AppColors.primaryTextColor,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
