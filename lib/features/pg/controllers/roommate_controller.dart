import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/features/authentication/models/user_model.dart';

class RoommateController extends GetxController {
  static RoommateController get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final isLoading = true.obs;
  final roommates = <UserModel>[].obs;

  final locationController = TextEditingController();
  final locationQuery = ''.obs;
  final selectedGender = 'Any Gender'.obs;

  final List<String> genderOptions = ['Any Gender', 'Male', 'Female'];
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;

  @override
  void onInit() {
    super.onInit();
    listenToRoommates();
  }

  void listenToRoommates() {
    isLoading.value = true;
    final currentUid = AuthenticationRepository.instance.authUser?.uid ?? '';

    _subscription = _db
        .collection('users')
        .where('role', isEqualTo: 'tenant')
        .snapshots()
        .listen(
      (snapshot) {
        final list = snapshot.docs
            .map((doc) => UserModel.fromSnapshot(doc))
            .where((u) => u.uid != currentUid && u.fullName.trim().isNotEmpty)
            .toList();
        roommates.assignAll(list);
        isLoading.value = false;
      },
      onError: (_) {
        isLoading.value = false;
      },
    );
  }

  List<UserModel> get filteredRoommates {
    final query = locationQuery.value.trim().toLowerCase();
    final gender = selectedGender.value;

    return roommates.where((user) {
      if (query.isNotEmpty) {
        final matchesCity = user.city.toLowerCase().contains(query);
        final matchesName = user.fullName.toLowerCase().contains(query);
        if (!matchesCity && !matchesName) return false;
      }

      if (gender != 'Any Gender') {
        if (user.gender.toLowerCase() != gender.toLowerCase()) return false;
      }

      return true;
    }).toList();
  }

  void resetFilters() {
    locationController.clear();
    locationQuery.value = '';
    selectedGender.value = 'Any Gender';
  }

  @override
  void onClose() {
    _subscription?.cancel();
    locationController.dispose();
    super.onClose();
  }
}
