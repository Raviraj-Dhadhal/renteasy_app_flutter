import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:renteasy_app/utilities/formatters/formatters.dart';

/// Model class representing user data in Firestore (`users` collection).
class UserModel {
  final String uid;
  String fullName;
  final String email;
  String phoneNumber;
  String city;
  String gender;
  String dob;
  String profilePicture;
  final String role;
  final List<String> wishlist;
  final DateTime? createdAt;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.city = '',
    this.gender = '',
    this.dob = '',
    this.profilePicture = '',
    this.role = 'tenant',
    this.wishlist = const [],
    this.createdAt,
  });

  /// Helper function to format phone number.
  String get formattedPhoneNo => AppFormatter.formatPhoneNumber(phoneNumber);

  /// Static function to create an empty user model.
  static UserModel empty() => UserModel(
        uid: '',
        fullName: '',
        email: '',
        phoneNumber: '',
      );

  /// Convert model to JSON structure for storing data in Firestore.
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'city': city,
      'gender': gender,
      'dob': dob,
      'profilePicture': profilePicture,
      'role': role,
      'wishlist': wishlist,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  /// Factory method to create a UserModel from a Firestore document snapshot.
  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return UserModel(
        uid: document.id,
        fullName: data['fullName'] ?? '',
        email: data['email'] ?? '',
        phoneNumber: data['phoneNumber'] ?? '',
        city: data['city'] ?? '',
        gender: data['gender'] ?? '',
        dob: data['dob'] ?? '',
        profilePicture: data['profilePicture'] ?? '',
        role: data['role'] ?? 'tenant',
        wishlist: List<String>.from(data['wishlist'] ?? []),
        createdAt: data['createdAt'] is Timestamp
            ? (data['createdAt'] as Timestamp).toDate()
            : null,
      );
    }
    return UserModel.empty();
  }
}
