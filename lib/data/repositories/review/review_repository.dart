import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/review_model.dart';
import 'package:renteasy_app/utilities/exceptions/firebase_exceptions.dart';
import 'package:renteasy_app/utilities/exceptions/platform_exceptions.dart';

class ReviewRepository extends GetxController {
  static ReviewRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Stream real-time reviews for a property from `properties/{propertyId}/reviews`
  Stream<List<ReviewModel>> streamPropertyReviews(String propertyId) {
    return _db
        .collection('properties')
        .doc(propertyId)
        .collection('reviews')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => ReviewModel.fromSnapshot(doc)).toList());
  }

  /// Add a review to `properties/{propertyId}/reviews`
  Future<void> addReview(String propertyId, ReviewModel review) async {
    try {
      final docRef = _db.collection('properties').doc(propertyId).collection('reviews').doc();
      final data = review.toJson();
      data['reviewId'] = docRef.id;
      await docRef.set(data);
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while posting your review.';
    }
  }

  /// Update helpful count on a review
  Future<void> updateHelpfulCount(String propertyId, String reviewId, int newCount) async {
    try {
      await _db
          .collection('properties')
          .doc(propertyId)
          .collection('reviews')
          .doc(reviewId)
          .update({'helpfulCount': newCount});
    } catch (_) {}
  }

  /// Fetch all reviews uploaded by a specific user across all properties
  Future<List<Map<String, dynamic>>> getUserReviews(String userId) async {
    try {
      if (userId.isEmpty) return [];
      final propsSnap = await _db.collection('properties').get();
      final List<Map<String, dynamic>> userReviews = [];

      for (final propDoc in propsSnap.docs) {
        final revSnap = await propDoc.reference
            .collection('reviews')
            .where('userId', isEqualTo: userId)
            .get();

        for (final revDoc in revSnap.docs) {
          userReviews.add({
            'propertyId': propDoc.id,
            'propertyTitle': propDoc.data()['title'] ?? 'Property',
            'propertyLocation': propDoc.data()['location'] ?? '',
            'review': ReviewModel.fromSnapshot(revDoc),
          });
        }
      }
      return userReviews;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching your reviews.';
    }
  }

  /// Seed deterministic dummy reviews for a property
  Future<void> seedPropertyReviews(String propertyId, List<ReviewModel> reviews) async {
    try {
      for (final review in reviews) {
        final docId = review.reviewId.isNotEmpty
            ? review.reviewId
            : _db.collection('properties').doc(propertyId).collection('reviews').doc().id;
        final data = review.toJson();
        data['reviewId'] = docId;
        await _db
            .collection('properties')
            .doc(propertyId)
            .collection('reviews')
            .doc(docId)
            .set(data);
      }
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Failed to seed reviews. Please try again.';
    }
  }
}
