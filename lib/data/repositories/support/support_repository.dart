import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/support_ticket_model.dart';
import 'package:renteasy_app/utilities/exceptions/firebase_exceptions.dart';
import 'package:renteasy_app/utilities/exceptions/platform_exceptions.dart';

class SupportRepository extends GetxController {
  static SupportRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Create a new support ticket in Firestore `support_tickets` collection
  Future<String> createTicket(SupportTicketModel ticket) async {
    try {
      final docRef = _db.collection('support_tickets').doc();
      final data = ticket.toJson();
      data['ticketId'] = docRef.id;
      await docRef.set(data);
      return docRef.id;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while sending your message. Please try again.';
    }
  }

  /// Stream support tickets submitted by the current user
  Stream<List<SupportTicketModel>> streamUserTickets(String userId) {
    if (userId.isEmpty) return Stream.value([]);
    return _db
        .collection('support_tickets')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => SupportTicketModel.fromSnapshot(doc)).toList());
  }
}
