import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/visit_model.dart';
import 'package:renteasy_app/utilities/exceptions/firebase_exceptions.dart';
import 'package:renteasy_app/utilities/exceptions/platform_exceptions.dart';

class VisitRepository extends GetxController {
  static VisitRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Check if the tenant already booked a visit for this property on the same date
  Future<bool> hasVisitForPropertyOnDate({
    required String tenantId,
    required String propertyId,
    required String visitDate,
  }) async {
    try {
      final snapshot = await _db
          .collection('visits')
          .where('tenantId', isEqualTo: tenantId)
          .where('propertyId', isEqualTo: propertyId)
          .where('visitDate', isEqualTo: visitDate)
          .get();
      return snapshot.docs.any((doc) => doc.data()['status'] != 'cancelled');
    } catch (_) {
      return false;
    }
  }

  /// Save a new visit request in Firestore `visits` collection
  Future<String> createVisit(VisitModel visit) async {
    try {
      final docRef = _db.collection('visits').doc();
      final data = visit.toJson();
      data['visitId'] = docRef.id;
      await docRef.set(data);
      return docRef.id;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while scheduling your visit. Please try again.';
    }
  }

  /// Stream visits booked by the current tenant
  Stream<List<VisitModel>> streamTenantVisits(String tenantId) {
    return _db
        .collection('visits')
        .where('tenantId', isEqualTo: tenantId)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => VisitModel.fromSnapshot(doc)).toList());
  }

  /// Cancel a pending visit
  Future<void> cancelVisit(String visitId) async {
    try {
      await _db.collection('visits').doc(visitId).update({'status': 'cancelled'});
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Could not cancel visit. Please try again.';
    }
  }
}
