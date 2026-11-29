import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              images.WhiteBrandLogo,
              width: 200,
              height: 200,
              fit: BoxFit.contain,
              placeholderBuilder: (_) => const SizedBox(
                width: 200,
                height: 200,
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            Text(
              'RentEasy',
              style: TextStyle(
                color: AppColors.primaryBrandTitleColor,
                fontSize: 38,
                fontFamily: 'poppins',
                fontWeight: FontWeight.w800,
                wordSpacing: -1,
              ),
            ),
            Text(
              'Smart Rental & Roommate Finder',
              style: TextStyle(
                color: AppColors.secondaryBrandTitleColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}