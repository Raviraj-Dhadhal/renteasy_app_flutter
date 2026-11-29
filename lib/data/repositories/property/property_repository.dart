import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/utilities/exceptions/firebase_exceptions.dart';
import 'package:renteasy_app/utilities/exceptions/platform_exceptions.dart';

class PropertyRepository extends GetxController {
  static PropertyRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Real-time stream of approved properties from Firestore
  Stream<List<PropertyModel>> streamApprovedProperties() {
    return _db
        .collection('properties')
        .where('approvalStatus', isEqualTo: 'approved')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => PropertyModel.fromSnapshot(doc)).toList());
  }

  /// Fetch all approved properties once
  Future<List<PropertyModel>> getAllApprovedProperties() async {
    try {
      final snapshot = await _db
          .collection('properties')
          .where('approvalStatus', isEqualTo: 'approved')
          .get();
      return snapshot.docs.map((doc) => PropertyModel.fromSnapshot(doc)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching properties.';
    }
  }

  /// Upload sample properties to Firestore (1-click seeder using local asset paths)
  Future<void> uploadDummyProperties(List<PropertyModel> properties) async {
    try {
      for (final property in properties) {
        await _db
            .collection('properties')
            .doc(property.propertyId)
            .set(property.toJson());
      }
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Failed to upload properties. Please try again.';
    }
  }

  /// Distribute all existing properties evenly across owner_1, owner_2, and owner_3
  Future<int> redistributePropertiesAcrossOwners() async {
    try {
      const owners = [
        {'id': 'owner_1', 'name': 'Rajesh Patel', 'phone': '+91 98222 11111'},
        {'id': 'owner_2', 'name': 'Suresh Mehta', 'phone': '+91 98222 22222'},
        {'id': 'owner_3', 'name': 'Priya Desai', 'phone': '+91 98222 33333'},
      ];

      final snapshot = await _db.collection('properties').get();
      for (int i = 0; i < snapshot.docs.length; i++) {
        final owner = owners[i % owners.length];
        await snapshot.docs[i].reference.update({
          'ownerId': owner['id'],
          'ownerName': owner['name'],
          'ownerPhone': owner['phone'],
        });
      }
      return snapshot.docs.length;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw AppPlatformException(e.code).message;
    } catch (e) {
      throw 'Failed to redistribute properties. Please try again.';
    }
  }
}
