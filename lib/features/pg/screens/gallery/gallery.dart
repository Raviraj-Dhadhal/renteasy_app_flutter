import 'package:flutter/material.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/features/pg/screens/gallery/widgets/gallery_hero_image.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({
    super.key,
    this.propertyTitle = 'Gallery',
    this.heroImage = images.propertyHome1,
    this.galleryImages = const [],
  });

  final String propertyTitle;
  final String heroImage;
  final List<String> galleryImages;

  @override
  Widget build(BuildContext context) {
    final List<String> allPhotos = [
      if (heroImage.isNotEmpty) heroImage,
      ...galleryImages.where((img) => img.isNotEmpty && img != heroImage),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        titleText: propertyTitle,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Property Hero Image with live count badge
              GalleryHeroImage(
                image: allPhotos.isNotEmpty ? allPhotos.first : images.propertyHome1,
                countText: '1/${allPhotos.isEmpty ? 1 : allPhotos.length}',
              ),
              const SizedBox(height: 20.0),

              const Text(
                'Property Photos',
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'poppins',
                  color: AppColors.primaryTextColor,
                ),
              ),
              const SizedBox(height: 12.0),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allPhotos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.0,
                  mainAxisSpacing: 12.0,
                  childAspectRatio: 1.25,
                ),
                itemBuilder: (context, index) {
                  final img = allPhotos[index];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: img.startsWith('http')
                        ? Image.network(
                            img,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => _fallbackTile(),
                          )
                        : Image.asset(
                            img,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => _fallbackTile(),
                          ),
                  );
                },
              ),
              const SizedBox(height: 32.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fallbackTile() {
    return Container(
      color: const Color(0xFFEFF2FE),
      child: const Icon(Icons.image, color: AppColors.button),
    );
  }
}
