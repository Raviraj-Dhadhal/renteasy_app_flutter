import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String reviewId;
  final String userId;
  final String userName;
  final String userAvatar;
  final int rating;
  final String comment;
  final String attachedImage;
  final int helpfulCount;
  final DateTime? createdAt;

  ReviewModel({
    this.reviewId = '',
    required this.userId,
    required this.userName,
    this.userAvatar = '',
    required this.rating,
    required this.comment,
    this.attachedImage = '',
    this.helpfulCount = 0,
    this.createdAt,
  });

  static ReviewModel empty() => ReviewModel(
        userId: '',
        userName: '',
        rating: 5,
        comment: '',
      );

  String get timeAgo {
    if (createdAt == null) return 'Recently';
    final diff = DateTime.now().difference(createdAt!);
    if (diff.inDays >= 30) {
      final months = (diff.inDays / 30).floor();
      return months == 1 ? '1 month ago' : '$months months ago';
    } else if (diff.inDays >= 7) {
      final weeks = (diff.inDays / 7).floor();
      return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
    } else if (diff.inDays >= 1) {
      return diff.inDays == 1 ? '1 day ago' : '${diff.inDays} days ago';
    } else if (diff.inHours >= 1) {
      return diff.inHours == 1 ? '1 hour ago' : '${diff.inHours} hours ago';
    }
    return 'Just now';
  }

  Map<String, dynamic> toJson() {
    return {
      'reviewId': reviewId,
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'attachedImage': attachedImage,
      'helpfulCount': helpfulCount,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory ReviewModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data == null) return ReviewModel.empty();

    return ReviewModel(
      reviewId: data['reviewId'] ?? document.id,
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? 'Tenant',
      userAvatar: data['userAvatar'] ?? '',
      rating: (data['rating'] ?? 5).toInt(),
      comment: data['comment'] ?? '',
      attachedImage: data['attachedImage'] ?? '',
      helpfulCount: (data['helpfulCount'] ?? 0).toInt(),
      createdAt: data['createdAt'] is Timestamp ? (data['createdAt'] as Timestamp).toDate() : null,
    );
  }
}
