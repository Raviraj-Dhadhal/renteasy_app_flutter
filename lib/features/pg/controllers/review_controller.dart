import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/data/repositories/review/review_repository.dart';
import 'package:renteasy_app/features/pg/controllers/user_controller.dart';
import 'package:renteasy_app/features/pg/models/review_model.dart';
import 'package:renteasy_app/utilities/popups/loaders.dart';

class ReviewController extends GetxController {
  static ReviewController get instance => Get.find();

  final reviewRepository = Get.put(ReviewRepository());

  final isLoading = false.obs;
  final reviews = <ReviewModel>[].obs;
  final selectedFilter = 'All'.obs;
  final currentPropertyId = ''.obs;
  final likedReviewIds = <String>[].obs;

  final commentController = TextEditingController();
  final selectedRating = 5.obs;

  final List<String> filters = ['All', 'Latest', 'Highest Rating', 'Lowest Rating'];
  StreamSubscription<List<ReviewModel>>? _reviewsSubscription;

  /// Listen to reviews for a specific property
  void listenToPropertyReviews(String propertyId) {
    if (propertyId.isEmpty) {
      reviews.clear();
      return;
    }
    if (currentPropertyId.value == propertyId && _reviewsSubscription != null) return;

    currentPropertyId.value = propertyId;
    isLoading.value = true;
    _reviewsSubscription?.cancel();
    _reviewsSubscription = reviewRepository.streamPropertyReviews(propertyId).listen(
      (list) {
        reviews.assignAll(list);
        isLoading.value = false;
      },
      onError: (_) {
        isLoading.value = false;
      },
    );
  }

  List<ReviewModel> get filteredReviews {
    final list = reviews.toList();
    if (selectedFilter.value == 'Highest Rating') {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (selectedFilter.value == 'Lowest Rating') {
      list.sort((a, b) => a.rating.compareTo(b.rating));
    }
    return list;
  }

  String get averageRating {
    if (reviews.isEmpty) return '0.0';
    final total = reviews.fold<int>(0, (sum, r) => sum + r.rating);
    return (total / reviews.length).toStringAsFixed(1);
  }

  int get reviewCount => reviews.length;

  double starProgress(int star) {
    if (reviews.isEmpty) return 0.0;
    final count = reviews.where((r) => r.rating == star).length;
    return count / reviews.length;
  }

  Future<void> toggleHelpful(ReviewModel review) async {
    if (currentPropertyId.value.isEmpty || review.reviewId.isEmpty) return;
    final isLiked = likedReviewIds.contains(review.reviewId);
    final newCount = isLiked
        ? (review.helpfulCount > 0 ? review.helpfulCount - 1 : 0)
        : review.helpfulCount + 1;

    if (isLiked) {
      likedReviewIds.remove(review.reviewId);
    } else {
      likedReviewIds.add(review.reviewId);
    }

    await reviewRepository.updateHelpfulCount(currentPropertyId.value, review.reviewId, newCount);
  }

  Future<void> submitReview(String propertyId) async {
    final comment = commentController.text.trim();
    if (comment.isEmpty) {
      AppLoaders.warningSnackBar(title: 'Empty Review', message: 'Please write a short comment.');
      return;
    }
    try {
      final uid = AuthenticationRepository.instance.authUser?.uid ?? '';
      final name = Get.isRegistered<UserController>() && UserController.instance.user.value.fullName.isNotEmpty
          ? UserController.instance.user.value.fullName
          : 'Tenant';

      final review = ReviewModel(
        userId: uid,
        userName: name,
        rating: selectedRating.value,
        comment: comment,
      );
      await reviewRepository.addReview(propertyId, review);
      commentController.clear();
      selectedRating.value = 5;
      Get.back();
      AppLoaders.successSnackBar(title: 'Review Posted', message: 'Thank you for your feedback!');
    } catch (e) {
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  @override
  void onClose() {
    _reviewsSubscription?.cancel();
    commentController.dispose();
    super.onClose();
  }
}
