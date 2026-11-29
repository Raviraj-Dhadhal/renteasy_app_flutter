import 'package:cloud_firestore/cloud_firestore.dart';

class VisitModel {
  final String visitId;
  final String propertyId;
  final String propertyTitle;
  final String propertyLocation;
  final String propertyImage;
  final String ownerId;
  final String tenantId;
  final String tenantName;
  final String tenantPhone;
  final String tenantEmail;
  final String visitDate;
  final String timeSlot;
  final String purpose;
  final String specialRequest;
  final String status;
  final DateTime? createdAt;

  VisitModel({
    this.visitId = '',
    required this.propertyId,
    required this.propertyTitle,
    required this.propertyLocation,
    this.propertyImage = '',
    required this.ownerId,
    required this.tenantId,
    required this.tenantName,
    required this.tenantPhone,
    required this.tenantEmail,
    required this.visitDate,
    required this.timeSlot,
    this.purpose = 'View Property',
    this.specialRequest = '',
    this.status = 'pending',
    this.createdAt,
  });

  static VisitModel empty() => VisitModel(
        propertyId: '',
        propertyTitle: '',
        propertyLocation: '',
        ownerId: '',
        tenantId: '',
        tenantName: '',
        tenantPhone: '',
        tenantEmail: '',
        visitDate: '',
        timeSlot: '',
      );

  Map<String, dynamic> toJson() {
    return {
      'visitId': visitId,
      'propertyId': propertyId,
      'propertyTitle': propertyTitle,
      'propertyLocation': propertyLocation,
      'propertyImage': propertyImage,
      'ownerId': ownerId,
      'tenantId': tenantId,
      'tenantName': tenantName,
      'tenantPhone': tenantPhone,
      'tenantEmail': tenantEmail,
      'visitDate': visitDate,
      'timeSlot': timeSlot,
      'purpose': purpose,
      'specialRequest': specialRequest,
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory VisitModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data == null) return VisitModel.empty();

    return VisitModel(
      visitId: data['visitId'] ?? document.id,
      propertyId: data['propertyId'] ?? '',
      propertyTitle: data['propertyTitle'] ?? '',
      propertyLocation: data['propertyLocation'] ?? '',
      propertyImage: data['propertyImage'] ?? '',
      ownerId: data['ownerId'] ?? '',
      tenantId: data['tenantId'] ?? '',
      tenantName: data['tenantName'] ?? '',
      tenantPhone: data['tenantPhone'] ?? '',
      tenantEmail: data['tenantEmail'] ?? '',
      visitDate: data['visitDate'] ?? '',
      timeSlot: data['timeSlot'] ?? '',
      purpose: data['purpose'] ?? 'View Property',
      specialRequest: data['specialRequest'] ?? '',
      status: data['status'] ?? 'pending',
      createdAt: data['createdAt'] is Timestamp ? (data['createdAt'] as Timestamp).toDate() : null,
    );
  }
}
