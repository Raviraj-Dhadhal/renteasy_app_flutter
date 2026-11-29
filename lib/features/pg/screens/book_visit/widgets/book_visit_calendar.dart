import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/controllers/book_visit_controller.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class BookVisitCalendar extends StatelessWidget {
  const BookVisitCalendar({super.key});

  static const List<String> _weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  static const List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = BookVisitController.instance;
    final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    return Obx(() {
      final monthDate = controller.focusedMonth.value;
      final selected = controller.selectedDate.value;

      final firstDayOfMonth = DateTime(monthDate.year, monthDate.month, 1);
      final daysInMonth = DateTime(monthDate.year, monthDate.month + 1, 0).day;
      // Sunday = 0, Monday = 1, ... Saturday = 6
      final leadingEmpty = firstDayOfMonth.weekday % 7;

      final List<DateTime?> cells = [
        ...List<DateTime?>.filled(leadingEmpty, null),
        for (int d = 1; d <= daysInMonth; d++) DateTime(monthDate.year, monthDate.month, d),
      ];
      while (cells.length % 7 != 0) {
        cells.add(null);
      }

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.propertyContainerBG,
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(color: const Color(0xFFEBEBF5)),
        ),
        child: Column(
          children: [
            // Month Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_months[monthDate.month - 1]} ${monthDate.year}',
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'poppins',
                    color: AppColors.primaryTextColor,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left, size: 20),
                      onPressed: controller.previousMonth,
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(4),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.chevron_right, size: 20),
                      onPressed: controller.nextMonth,
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(4),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12.0),

            // Weekday Labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _weekdays
                  .map(
                    (day) => SizedBox(
                      width: 32,
                      child: Text(
                        day,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11.0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondaryTextColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 8.0),

            // Calendar Weeks
            for (int i = 0; i < cells.length; i += 7) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: cells.sublist(i, i + 7).map((date) {
                  if (date == null) return const SizedBox(width: 32, height: 32);

                  final isPast = date.isBefore(today);
                  final isSelected = date.year == selected.year &&
                      date.month == selected.month &&
                      date.day == selected.day;

                  return GestureDetector(
                    onTap: isPast ? null : () => controller.selectDate(date),
                    child: Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.button : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${date.day}',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : isPast
                                  ? const Color(0xFFB0B0C4)
                                  : AppColors.primaryTextColor,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (i + 7 < cells.length) const SizedBox(height: 6.0),
            ],
          ],
        ),
      );
    });
  }
}
