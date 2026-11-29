import 'package:cloud_firestore/cloud_firestore.dart';

class SupportTicketModel {
  final String ticketId;
  final String userId;
  final String fullName;
  final String email;
  final String subject;
  final String message;
  final String status;
  final DateTime? createdAt;

  SupportTicketModel({
    this.ticketId = '',
    required this.userId,
    required this.fullName,
    required this.email,
    required this.subject,
    required this.message,
    this.status = 'open',
    this.createdAt,
  });

  static SupportTicketModel empty() => SupportTicketModel(
        userId: '',
        fullName: '',
        email: '',
        subject: '',
        message: '',
      );

  Map<String, dynamic> toJson() {
    return {
      'ticketId': ticketId,
      'userId': userId,
      'fullName': fullName,
      'email': email,
      'subject': subject,
      'message': message,
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory SupportTicketModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data == null) return SupportTicketModel.empty();

    return SupportTicketModel(
      ticketId: data['ticketId'] ?? document.id,
      userId: data['userId'] ?? '',
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      subject: data['subject'] ?? '',
      message: data['message'] ?? '',
      status: data['status'] ?? 'open',
      createdAt: data['createdAt'] is Timestamp ? (data['createdAt'] as Timestamp).toDate() : null,
    );
  }
}
