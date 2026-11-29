import 'package:cloud_firestore/cloud_firestore.dart';

class PropertyModel {
  final String propertyId;
  final String ownerId;
  final String ownerName;
  final String ownerPhone;
  final String title;
  final String description;
  final String propertyType;
  final String roomType;
  final String genderPreference;
  final double price;
  final double maintenance;
  final double securityDeposit;
  final String location;
  final double latitude;
  final double longitude;
  final int bedrooms;
  final int bathrooms;
  final int areaSqFt;
  final bool isFurnished;
  final bool hasParking;
  final String floor;
  final List<String> amenities;
  final String heroImage;
  final List<String> galleryImages;
  final double rating;
  final String availability;
  final bool isFeatured;
  final String approvalStatus;
  final DateTime? createdAt;

  PropertyModel({
    required this.propertyId,
    this.ownerId = 'owner_001',
    this.ownerName = 'Rajesh Patel',
    this.ownerPhone = '+91 98222 11111',
    required this.title,
    this.description = '',
    this.propertyType = 'PG',
    this.roomType = 'Shared',
    this.genderPreference = 'Any',
    required this.price,
    this.maintenance = 500,
    this.securityDeposit = 0,
    required this.location,
    this.latitude = 23.0365,
    this.longitude = 72.5611,
    this.bedrooms = 1,
    this.bathrooms = 1,
    this.areaSqFt = 500,
    this.isFurnished = true,
    this.hasParking = false,
    this.floor = '2nd Floor',
    this.amenities = const [],
    required this.heroImage,
    this.galleryImages = const [],
    this.rating = 4.5,
    this.availability = 'available',
    this.isFeatured = false,
    this.approvalStatus = 'approved',
    this.createdAt,
  });

  String get formattedPrice {
    final intVal = price.round();
    final str = intVal.toString();
    if (str.length > 3) {
      return '₹${str.substring(0, str.length - 3)},${str.substring(str.length - 3)}';
    }
    return '₹$str';
  }

  static PropertyModel empty() => PropertyModel(
        propertyId: '',
        title: '',
        price: 0,
        location: '',
        heroImage: '',
      );

  Map<String, dynamic> toJson() {
    return {
      'propertyId': propertyId,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'title': title,
      'description': description,
      'propertyType': propertyType,
      'roomType': roomType,
      'genderPreference': genderPreference,
      'price': price,
      'maintenance': maintenance,
      'securityDeposit': securityDeposit,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'areaSqFt': areaSqFt,
      'isFurnished': isFurnished,
      'hasParking': hasParking,
      'floor': floor,
      'amenities': amenities,
      'heroImage': heroImage,
      'galleryImages': galleryImages,
      'rating': rating,
      'availability': availability,
      'isFeatured': isFeatured,
      'approvalStatus': approvalStatus,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory PropertyModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data == null) return PropertyModel.empty();

    return PropertyModel(
      propertyId: document.id,
      ownerId: data['ownerId'] ?? 'owner_001',
      ownerName: data['ownerName'] ?? 'Rajesh Patel',
      ownerPhone: data['ownerPhone'] ?? '+91 98222 11111',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      propertyType: data['propertyType'] ?? 'PG',
      roomType: data['roomType'] ?? 'Shared',
      genderPreference: data['genderPreference'] ?? 'Any',
      price: (data['price'] ?? 0).toDouble(),
      maintenance: (data['maintenance'] ?? 0).toDouble(),
      securityDeposit: (data['securityDeposit'] ?? 0).toDouble(),
      location: data['location'] ?? '',
      latitude: (data['latitude'] ?? 23.0365).toDouble(),
      longitude: (data['longitude'] ?? 72.5611).toDouble(),
      bedrooms: (data['bedrooms'] ?? 1).toInt(),
      bathrooms: (data['bathrooms'] ?? 1).toInt(),
      areaSqFt: (data['areaSqFt'] ?? 500).toInt(),
      isFurnished: data['isFurnished'] ?? true,
      hasParking: data['hasParking'] ?? false,
      floor: data['floor'] ?? '2nd Floor',
      amenities: List<String>.from(data['amenities'] ?? []),
      heroImage: data['heroImage'] ?? '',
      galleryImages: List<String>.from(data['galleryImages'] ?? []),
      rating: (data['rating'] ?? 4.5).toDouble(),
      availability: data['availability'] ?? 'available',
      isFeatured: data['isFeatured'] ?? false,
      approvalStatus: data['approvalStatus'] ?? 'approved',
      createdAt: data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }
}
