import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/commons/widgets/texts/section_heading.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/features/pg/screens/gallery/gallery.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';

class PropertyDetailGalleryPreview extends StatelessWidget {
  const PropertyDetailGalleryPreview({super.key, this.property});

  final PropertyModel? property;

  @override
  Widget build(BuildContext context) {
    final heroImg = property?.heroImage ?? images.propertyHome1;
    final List<String> previews = (property != null && property!.galleryImages.isNotEmpty)
        ? property!.galleryImages
        : [heroImg];

    void openGallery() {
      Get.to(() => GalleryScreen(
            propertyTitle: property?.title ?? 'Gallery',
            heroImage: heroImg,
            galleryImages: previews,
          ));
    }

    return Column(
      children: [
        RSectionHeading(
          title: 'Gallery',
          buttonTitle: 'View All',
          onPressed: openGallery,
        ),
        const SizedBox(height: 10.0),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: previews.map((img) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: GestureDetector(
                  onTap: openGallery,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: img.startsWith('http')
                        ? Image.network(
                            img,
                            width: 110,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 110,
                              height: 100,
                              color: const Color(0xFFEFF2FE),
                              child: const Icon(Icons.image, color: AppColors.button),
                            ),
                          )
                        : Image.asset(
                            img,
                            width: 110,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 110,
                              height: 100,
                              color: const Color(0xFFEFF2FE),
                              child: const Icon(Icons.image, color: AppColors.button),
                            ),
                          ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
