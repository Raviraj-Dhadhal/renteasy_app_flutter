import 'dart:async';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/property/property_repository.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/utilities/constants/image_string.dart';
import 'package:renteasy_app/utilities/popups/full_screen_loader.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class PropertyController extends GetxController {
  static PropertyController get instance => Get.find();

  final isLoading = true.obs;
  final propertyRepository = Get.put(PropertyRepository());
  RxList<PropertyModel> allProperties = <PropertyModel>[].obs;
  StreamSubscription<List<PropertyModel>>? _propertySubscription;

  List<PropertyModel> get featuredProperties =>
      allProperties.where((p) => p.isFeatured).toList();

  List<PropertyModel> get nearbyProperties =>
      allProperties.where((p) => !p.isFeatured).toList().isNotEmpty
          ? allProperties.where((p) => !p.isFeatured).toList()
          : allProperties.toList();

  @override
  void onInit() {
    super.onInit();
    listenToProperties();
  }

  /// Listen to real-time updates from Firestore `properties` collection
  void listenToProperties() {
    isLoading.value = true;
    _propertySubscription = propertyRepository.streamApprovedProperties().listen(
      (properties) {
        allProperties.assignAll(properties);
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        AppLoaders.errorSnackBar(
          title: 'Oh Snap!',
          message: error.toString(),
        );
      },
    );
  }

  /// Filter properties by search query / category chip
  List<PropertyModel> getPropertiesByQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty || q == 'all' || q == 'filtered properties') {
      return allProperties;
    }
    return allProperties.where((p) {
      return p.title.toLowerCase().contains(q) ||
          p.location.toLowerCase().contains(q) ||
          p.propertyType.toLowerCase().contains(q) ||
          p.roomType.toLowerCase().contains(q);
    }).toList();
  }

  /// 1-click upload of existing sample properties into Firestore
  Future<void> uploadDummyData() async {
    try {
      AppFullScreenLoader.openLoadingDialog('Uploading sample properties...');
      await propertyRepository.uploadDummyProperties(_dummyProperties);
      AppFullScreenLoader.stopLoading();
      AppLoaders.successSnackBar(
        title: 'Success',
        message: '${_dummyProperties.length} properties uploaded to Firestore!',
      );
    } catch (e) {
      AppFullScreenLoader.stopLoading();
      AppLoaders.errorSnackBar(title: 'Upload Failed', message: e.toString());
    }
  }

  @override
  void onClose() {
    _propertySubscription?.cancel();
    super.onClose();
  }

  static final List<PropertyModel> _dummyProperties = [
    PropertyModel(
      propertyId: 'prop_001',
      title: 'Luxury Studio',
      location: 'Navrangpura, Ahmedabad',
      price: 12000,
      securityDeposit: 12000,
      propertyType: 'Studio',
      roomType: 'Private',
      genderPreference: 'Any',
      rating: 4.8,
      isFeatured: true,
      bedrooms: 1,
      bathrooms: 1,
      areaSqFt: 650,
      hasParking: true,
      floor: '3rd Floor',
      amenities: ['Wi-Fi', 'AC', 'Furnished', 'Security'],
      heroImage: images.propertyHome1,
      galleryImages: [images.propertyHome1, images.propertyLivingRoom, images.propertyBedroom],
      description: 'Bright and airy studio apartment in the heart of Navrangpura with high-speed Wi-Fi and full furnishings.',
    ),
    PropertyModel(
      propertyId: 'prop_002',
      title: 'Skyline Penthouse',
      location: 'Satellite, Ahmedabad',
      price: 25000,
      securityDeposit: 25000,
      propertyType: 'Flat',
      roomType: '2BHK',
      genderPreference: 'Any',
      rating: 4.9,
      isFeatured: true,
      bedrooms: 2,
      bathrooms: 2,
      areaSqFt: 1400,
      hasParking: true,
      floor: '8th Floor',
      amenities: ['Parking', 'Kitchen', 'Attached Bathroom', 'Gym'],
      heroImage: images.propertyHome2,
      galleryImages: [images.propertyHome2, images.propertyHome2Living, images.propertyKitchen],
      description: 'Spacious 2BHK penthouse with panoramic city views, modular kitchen, and covered parking.',
    ),
    PropertyModel(
      propertyId: 'prop_003',
      title: 'Modern 2BHK Apartment',
      location: 'Kalawad Road, Rajkot',
      price: 18000,
      securityDeposit: 18000,
      propertyType: 'Flat',
      roomType: '2BHK',
      genderPreference: 'Any',
      rating: 4.8,
      isFeatured: true,
      bedrooms: 2,
      bathrooms: 2,
      areaSqFt: 1200,
      hasParking: true,
      floor: '4th Floor',
      amenities: ['Wi-Fi', 'AC', 'Furnished', 'Security'],
      heroImage: images.propertyHome2Living,
      galleryImages: [images.propertyHome2Living, images.propertyBedroom, images.propertyKitchen],
      description: 'Experience comfort in this bright 2BHK apartment located near top colleges and IT hubs on Kalawad Road.',
    ),
    PropertyModel(
      propertyId: 'prop_004',
      title: 'Cozy Urban Nest',
      location: 'Amin Marg, Rajkot',
      price: 8500,
      securityDeposit: 8500,
      propertyType: 'PG',
      roomType: 'Shared',
      genderPreference: 'Male',
      rating: 4.7,
      isFeatured: false,
      bedrooms: 1,
      bathrooms: 1,
      areaSqFt: 450,
      floor: '2nd Floor',
      amenities: ['Wi-Fi', 'AC', 'Laundry', 'Kitchen'],
      heroImage: images.propertyHome3,
      galleryImages: [images.propertyHome3, images.propertyBedroom],
      description: 'Clean and peaceful PG stay with home-cooked meals, daily housekeeping, and 24/7 security.',
    ),
    PropertyModel(
      propertyId: 'prop_005',
      title: 'Comfort PG Stay',
      location: 'Yagnik Road, Rajkot',
      price: 6500,
      securityDeposit: 6500,
      propertyType: 'PG',
      roomType: 'Shared',
      genderPreference: 'Female',
      rating: 4.5,
      isFeatured: false,
      bedrooms: 1,
      bathrooms: 1,
      areaSqFt: 400,
      floor: '1st Floor',
      amenities: ['Wi-Fi', 'Laundry', 'Security'],
      heroImage: images.propertyBedroom,
      galleryImages: [images.propertyBedroom, images.propertyKitchen],
      description: 'Safe and budget-friendly girls PG near university bus stop with Wi-Fi and laundry included.',
    ),
    PropertyModel(
      propertyId: 'prop_006',
      title: 'Modern Studio Flat',
      location: 'University Road, Rajkot',
      price: 10500,
      securityDeposit: 10500,
      propertyType: 'Hostel',
      roomType: 'Private',
      genderPreference: 'Any',
      rating: 4.8,
      isFeatured: false,
      bedrooms: 1,
      bathrooms: 1,
      areaSqFt: 520,
      hasParking: true,
      floor: '3rd Floor',
      amenities: ['Wi-Fi', 'AC', 'Parking', 'Kitchen'],
      heroImage: images.propertyKitchen,
      galleryImages: [images.propertyKitchen, images.propertyLivingRoom],
      description: 'Independent hostel room with attached bathroom, study desk, and high-speed fiber internet.',
    ),
    PropertyModel(
      propertyId: 'prop_007',
      title: 'Elite Co-Living PG',
      location: 'SG Highway, Ahmedabad',
      price: 9500,
      securityDeposit: 9500,
      propertyType: 'Co-Living',
      roomType: 'Shared',
      genderPreference: 'Any',
      rating: 4.7,
      isFeatured: true,
      bedrooms: 1,
      bathrooms: 1,
      areaSqFt: 500,
      hasParking: true,
      floor: '5th Floor',
      amenities: ['Wi-Fi', 'AC', 'Gym', 'Laundry'],
      heroImage: images.propertyLivingRoom,
      galleryImages: [images.propertyLivingRoom, images.propertyBedroom],
      description: 'Modern co-living space for students and working professionals with gym, lounge, and high-speed Wi-Fi.',
    ),
  ];
}
