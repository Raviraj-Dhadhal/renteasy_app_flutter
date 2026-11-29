import 'package:cloud_firestore/cloud_firestore.dart';

class RentalRequestModel {
  final String requestId;
  final String propertyId;
  final String propertyTitle;
  final String propertyLocation;
  final String propertyPrice;
  final String propertyImage;
  final String ownerId;
  final String tenantId;
  final String fullName;
  final String mobileNumber;
  final String email;
  final String moveInDate;
  final String rentalDuration;
  final String occupants;
  final String messageToOwner;
  final String status;
  final DateTime? createdAt;

  RentalRequestModel({
    this.requestId = '',
    required this.propertyId,
    this.propertyTitle = '',
    this.propertyLocation = '',
    this.propertyPrice = '',
    this.propertyImage = '',
    required this.ownerId,
    required this.tenantId,
    required this.fullName,
    required this.mobileNumber,
    required this.email,
    required this.moveInDate,
    this.rentalDuration = '11 Months',
    this.occupants = '1 Person',
    this.messageToOwner = '',
    this.status = 'pending',
    this.createdAt,
  });

  static RentalRequestModel empty() => RentalRequestModel(
        propertyId: '',
        ownerId: '',
        tenantId: '',
        fullName: '',
        mobileNumber: '',
        email: '',
        moveInDate: '',
      );

  Map<String, dynamic> toJson() {
    return {
      'requestId': requestId,
      'propertyId': propertyId,
      'propertyTitle': propertyTitle,
      'propertyLocation': propertyLocation,
      'propertyPrice': propertyPrice,
      'propertyImage': propertyImage,
      'ownerId': ownerId,
      'tenantId': tenantId,
      'fullName': fullName,
      'mobileNumber': mobileNumber,
      'email': email,
      'moveInDate': moveInDate,
      'rentalDuration': rentalDuration,
      'occupants': occupants,
      'messageToOwner': messageToOwner,
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory RentalRequestModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data == null) return RentalRequestModel.empty();

    return RentalRequestModel(
      requestId: data['requestId'] ?? document.id,
      propertyId: data['propertyId'] ?? '',
      propertyTitle: data['propertyTitle'] ?? '',
      propertyLocation: data['propertyLocation'] ?? '',
      propertyPrice: data['propertyPrice'] ?? '',
      propertyImage: data['propertyImage'] ?? '',
      ownerId: data['ownerId'] ?? '',
      tenantId: data['tenantId'] ?? '',
      fullName: data['fullName'] ?? '',
      mobileNumber: data['mobileNumber'] ?? '',
      email: data['email'] ?? '',
      moveInDate: data['moveInDate'] ?? '',
      rentalDuration: data['rentalDuration'] ?? '11 Months',
      occupants: data['occupants'] ?? '1 Person',
      messageToOwner: data['messageToOwner'] ?? '',
      status: data['status'] ?? 'pending',
      createdAt: data['createdAt'] is Timestamp ? (data['createdAt'] as Timestamp).toDate() : null,
    );
  }
}
