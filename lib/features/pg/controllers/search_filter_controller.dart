import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';

class SearchFilterController extends GetxController {
  static SearchFilterController get instance => Get.find();

  // Variables
  final localStorage = GetStorage();
  final searchText = TextEditingController();

  final searchQuery = ''.obs;
  final minBudget = 2000.0.obs;
  final maxBudget = 30000.0.obs;
  final selectedPropertyType = ''.obs;
  final selectedGender = 'Any'.obs;
  final selectedRoomType = ''.obs;
  final selectedAmenities = <String>[].obs;
  final selectedSortOption = 'Price: Low to High'.obs;
  final recentSearches = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load saved recent searches from GetStorage
    final saved = localStorage.read<List>('RECENT_SEARCHES');
    if (saved != null) {
      recentSearches.assignAll(saved.cast<String>());
    }
  }

  // Save a search term to local storage
  void addRecentSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    recentSearches.remove(trimmed);
    recentSearches.insert(0, trimmed);
    if (recentSearches.length > 6) {
      recentSearches.removeLast();
    }
    localStorage.write('RECENT_SEARCHES', recentSearches.toList());
  }

  // Toggle an amenity chip
  void toggleAmenity(String amenity) {
    if (selectedAmenities.contains(amenity)) {
      selectedAmenities.remove(amenity);
    } else {
      selectedAmenities.add(amenity);
    }
  }

  // Reset all filters back to default
  void resetFilters() {
    minBudget.value = 1000.0;
    maxBudget.value = 50000.0;
    selectedPropertyType.value = '';
    selectedGender.value = 'Any';
    selectedRoomType.value = '';
    selectedAmenities.clear();
    selectedSortOption.value = 'Price: Low to High';
  }

  // Get live filtered & sorted properties from PropertyController
  List<PropertyModel> get filteredProperties {
    final propertyController = Get.put(PropertyController());
    final list = propertyController.allProperties.where((p) {
      // 1. Text search filter
      final q = searchQuery.value.trim().toLowerCase();
      if (q.isNotEmpty && q != 'all' && q != 'filtered properties') {
        final matchesText = p.title.toLowerCase().contains(q) ||
            p.location.toLowerCase().contains(q) ||
            p.propertyType.toLowerCase().contains(q) ||
            p.roomType.toLowerCase().contains(q);
        if (!matchesText) return false;
      }

      // 2. Budget range filter
      if (p.price < minBudget.value || p.price > maxBudget.value) {
        return false;
      }

      // 3. Property type filter
      if (selectedPropertyType.value.isNotEmpty &&
          p.propertyType.toLowerCase() != selectedPropertyType.value.toLowerCase()) {
        return false;
      }

      // 4. Gender preference filter
      if (selectedGender.value != 'Any' &&
          p.genderPreference != 'Any' &&
          p.genderPreference.toLowerCase() != selectedGender.value.toLowerCase()) {
        return false;
      }

      // 5. Room type filter
      if (selectedRoomType.value.isNotEmpty &&
          p.roomType.toLowerCase() != selectedRoomType.value.toLowerCase()) {
        return false;
      }

      // 6. Amenities filter
      for (final amenity in selectedAmenities) {
        final hasAmenity = p.amenities.any(
          (a) => a.toLowerCase() == amenity.toLowerCase(),
        );
        if (!hasAmenity) return false;
      }

      return true;
    }).toList();

    // Sort results
    switch (selectedSortOption.value) {
      case 'Price: High to Low':
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Highest Rating':
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Price: Low to High':
      default:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
    }

    return list;
  }

  @override
  void onClose() {
    searchText.dispose();
    super.onClose();
  }
}
