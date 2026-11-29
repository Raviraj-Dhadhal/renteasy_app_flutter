import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:renteasy_app/commons/widgets/app_bar/appbar.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/features/pg/controllers/property_controller.dart';
import 'package:renteasy_app/features/pg/models/property_model.dart';
import 'package:renteasy_app/features/pg/screens/rent_agreement/widgets/agreement_id_card.dart';
import 'package:renteasy_app/features/pg/screens/rent_agreement/widgets/agreement_property_card.dart';
import 'package:renteasy_app/features/pg/screens/rent_agreement/widgets/agreement_sections_list.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';
import 'package:renteasy_app/utilities/constants/sizes.dart';

class RentAgreementScreen extends StatelessWidget {
  const RentAgreementScreen({super.key});

  Future<Map<String, dynamic>?> _loadAgreementData() async {
    final uid = AuthenticationRepository.instance.authUser?.uid ?? '';
    if (uid.isEmpty) return null;

    final db = FirebaseFirestore.instance;
    String propertyId = '';
    String duration = '11 Months';
    String moveInDate = '';

    // 1. Check if user has an approved rental request
    final reqSnap = await db
        .collection('rental_requests')
        .where('tenantId', isEqualTo: uid)
        .where('status', isEqualTo: 'approved')
        .limit(1)
        .get();

    if (reqSnap.docs.isNotEmpty) {
      final data = reqSnap.docs.first.data();
      propertyId = (data['propertyId'] ?? '').toString();
      duration = (data['rentalDuration'] ?? '11 Months').toString();
      moveInDate = (data['moveInDate'] ?? '').toString();
    } else {
      // 2. Or check if assignedPropertyId is set on users/{uid} in Firebase
      final userDoc = await db.collection('users').doc(uid).get();
      if (userDoc.exists) {
        propertyId = (userDoc.data()?['assignedPropertyId'] ?? '').toString();
      }
    }

    if (propertyId.isEmpty) return null;

    PropertyModel? property;
    final cached = PropertyController.instance.allProperties
        .where((p) => p.propertyId == propertyId)
        .toList();
    if (cached.isNotEmpty) {
      property = cached.first;
    } else {
      final propDoc = await db.collection('properties').doc(propertyId).get();
      if (propDoc.exists) {
        property = PropertyModel.fromSnapshot(propDoc);
      }
    }

    if (property == null) return null;
    return {
      'property': property,
      'duration': duration,
      'moveInDate': moveInDate,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: RAppBar(
        showBackArrow: true,
        showLogout: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rent Agreement',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: AppColors.primaryTextColor)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Your active PG rental terms & pricing',
              style: TextStyle(
                fontSize: 12.0,
                color: AppColors.secondaryTextColor,
                fontFamily: 'poppins',
              ),
            ),
          ],
        ),
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _loadAgreementData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.button));
          }

          final data = snapshot.data;
          if (data == null) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.defaultSpace),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.description_outlined, size: 64, color: AppColors.button),
                    SizedBox(height: 16),
                    Text(
                      'No Active Rent Agreement',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'You have not been assigned to any PG yet. Once an owner approves your rental request, your agreement will appear here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryTextColor,
                        fontFamily: 'poppins',
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final property = data['property'] as PropertyModel;
          final duration = data['duration'] as String;
          final moveInDate = data['moveInDate'] as String;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(AppSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Agreement ID & Dates Card
                  AgreementIdCard(
                    agreementId: '#RE-${property.propertyId.toUpperCase()}',
                    status: 'Active',
                    createdDate: moveInDate.isNotEmpty ? moveInDate : 'Active',
                    effectiveDate: moveInDate.isNotEmpty ? moveInDate : 'Active',
                    expiryDate: duration,
                  ),
                  const SizedBox(height: 16.0),

                  // Property Card with PG Title, Location, Rent & Security Deposit
                  AgreementPropertyCard(
                    title: property.title,
                    location: property.location,
                    monthlyRent: property.formattedPrice,
                    securityDeposit: '₹${property.securityDeposit.round()}',
                    image: property.heroImage,
                  ),
                  const SizedBox(height: 18.0),

                  // Common PG Rental Rules & Clauses
                  AgreementSectionsList(
                    ownerName: property.ownerName,
                    ownerPhone: property.ownerPhone,
                    monthlyRent: property.formattedPrice,
                    maintenance: '₹${property.maintenance.round()}',
                    duration: duration,
                  ),
                  const SizedBox(height: 32.0),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
