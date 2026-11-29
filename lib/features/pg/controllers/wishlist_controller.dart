import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/user/user_repository.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class WishlistController extends GetxController {
  static WishlistController get instance => Get.find();

  final RxList<String> wishlistIds = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    final userController = Get.put(UserController());
    wishlistIds.assignAll(userController.user.value.wishlist);

    // Keep synced whenever user record finishes fetching from Firestore
    ever(userController.user, (userModel) {
      wishlistIds.assignAll(userModel.wishlist);
    });
  }

  bool isFavorite(String propertyId) => wishlistIds.contains(propertyId);

  List<PropertyModel> get favoriteProperties {
    final propertyController = Get.put(PropertyController());
    return propertyController.allProperties
        .where((p) => wishlistIds.contains(p.propertyId))
        .toList();
  }

  Future<void> toggleWishlist(String propertyId) async {
    if (propertyId.isEmpty) return;

    final wasFavorite = wishlistIds.contains(propertyId);
    if (wasFavorite) {
      wishlistIds.remove(propertyId);
    } else {
      wishlistIds.add(propertyId);
    }

    try {
      final userRepo = Get.put(UserRepository());
      await userRepo.updateSingleField({'wishlist': wishlistIds.toList()});

      // Keep UserController's cached user in sync
      UserController.instance.user.update((val) {
        if (val != null) {
          val.wishlist
            ..clear()
            ..addAll(wishlistIds);
        }
      });

      AppLoaders.successSnackBar(
        title: wasFavorite ? 'Removed' : 'Saved',
        message: wasFavorite
            ? 'Property removed from your wishlist.'
            : 'Property added to your wishlist!',
        duration: 2,
      );
    } catch (e) {
      // Revert on failure
      if (wasFavorite) {
        wishlistIds.add(propertyId);
      } else {
        wishlistIds.remove(propertyId);
      }
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
