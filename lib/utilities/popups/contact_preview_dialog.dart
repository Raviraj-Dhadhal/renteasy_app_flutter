import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';
import 'package:url_launcher/url_launcher.dart';

class AppContactPreview {
  static void show({
    required String name,
    required String phoneNumber,
  }) {
    final cleanPhone = phoneNumber.replaceAll(' ', '');
    final waDigits = cleanPhone.replaceAll(RegExp(r'[^0-9]'), '');
    final waNumber = waDigits.length == 10 ? '91$waDigits' : waDigits;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Color(0xFFEDEAFD),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.phone_in_talk_rounded, color: AppColors.button, size: 32),
              ),
              const SizedBox(height: 14),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'poppins',
                  color: AppColors.primaryTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6FB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      phoneNumber,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'poppins',
                        color: AppColors.button,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: phoneNumber));
                        AppLoaders.successSnackBar(
                          title: 'Copied',
                          message: 'Phone number copied to clipboard',
                          duration: 2,
                        );
                      },
                      child: const Icon(Icons.copy_rounded, size: 18, color: AppColors.button),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Call / SMS / WhatsApp row
              Row(
                children: [
                  Expanded(
                    child: _actionButton(
                      icon: Icons.call_rounded,
                      label: 'Call',
                      color: AppColors.button,
                      onTap: () async {
                        final uri = Uri(scheme: 'tel', path: cleanPhone);
                        await launchUrl(uri);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _actionButton(
                      icon: Icons.sms_outlined,
                      label: 'SMS',
                      color: const Color(0xFF0EA5E9),
                      onTap: () async {
                        final uri = Uri(scheme: 'sms', path: cleanPhone);
                        await launchUrl(uri);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _actionButton(
                      icon: Icons.chat_rounded,
                      label: 'WhatsApp',
                      color: const Color(0xFF22C55E),
                      onTap: () async {
                        final uri = Uri.parse('https://wa.me/$waNumber');
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Copy Number & Cancel
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: phoneNumber));
                        AppLoaders.successSnackBar(
                          title: 'Copied',
                          message: '$phoneNumber copied!',
                          duration: 2,
                        );
                      },
                      icon: const Icon(Icons.copy_rounded, size: 16, color: AppColors.button),
                      label: const Text(
                        'Copy',
                        style: TextStyle(color: AppColors.button, fontWeight: FontWeight.w600),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.button),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFF1F1F8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
                fontFamily: 'poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
