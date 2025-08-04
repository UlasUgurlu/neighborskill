import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String phone;
  final String displayName;
  final String? photoURL;
  final UserLocation location;
  final List<String> skills;
  final List<String> needs;
  final List<String> availability;
  final double rating;
  final int reviewCount;
  final bool isPremium;
  final DateTime createdAt;
  final bool isVerified;

  UserModel({
    required this.uid, 
    required this.email,
    required this.phone,
    required this.displayName,
    this.photoURL,
    required this.location,
    required this.skills,
    required this.needs,
    required this.availability,
    required this.rating,
    required this.reviewCount,
    required this.isPremium,
    required this.createdAt,
    required this.isVerified,
  });

  // Firebase'den gelen verileri UserModel'e dönüştürme
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      displayName: data['displayName'] ?? '',
      photoURL: data['photoURL'],
      location: UserLocation.fromMap(data['location'] ?? {}),
      skills: List<String>.from(data['skills'] ?? []),
      needs: List<String>.from(data['needs'] ?? []),
      availability: List<String>.from(data['availability'] ?? []),
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewCount: data['reviewCount'] ?? 0,
      isPremium: data['isPremium'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isVerified: data['isVerified'] ?? false,
    );
  }

  // UserModel'i Firebase'e kaydedilecek Map formatına dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'phone': phone,
      'displayName': displayName,
      'photoURL': photoURL,
      'location': location.toMap(),
      'skills': skills,
      'needs': needs,
      'availability': availability,
      'rating': rating,
      'reviewCount': reviewCount,
      'isPremium': isPremium,
      'createdAt': Timestamp.fromDate(createdAt),
      'isVerified': isVerified,
    };
  }

  // Kullanıcı bilgilerini güncellemek için mevcut nesnenin kopyasını oluşturma
  UserModel copyWith({
    String? displayName,
    String? photoURL,
    UserLocation? location,
    List<String>? skills,
    List<String>? needs,
    List<String>? availability,
    double? rating,
    int? reviewCount,
    bool? isPremium,
    bool? isVerified,
  }) {
    return UserModel(
      uid: this.uid,
      email: this.email,
      phone: this.phone,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      location: location ?? this.location,
      skills: skills ?? this.skills,
      needs: needs ?? this.needs,
      availability: availability ?? this.availability,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isPremium: isPremium ?? this.isPremium,
      createdAt: this.createdAt,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}

class UserLocation {
  final String neighborhood;
  final String district;
  final GeoPoint coordinates;

  UserLocation({
    required this.neighborhood,
    required this.district,
    required this.coordinates,
  });

  factory UserLocation.fromMap(Map<String, dynamic> map) {
    return UserLocation(
      neighborhood: map['neighborhood'] ?? '',
      district: map['district'] ?? '',
      coordinates: map['coordinates'] != null 
          ? GeoPoint(
              (map['coordinates']['lat'] ?? 0.0).toDouble(), 
              (map['coordinates']['lng'] ?? 0.0).toDouble()
            )
          : GeoPoint(0, 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'neighborhood': neighborhood,
      'district': district,
      'coordinates': {
        'lat': coordinates.latitude,
        'lng': coordinates.longitude,
      },
    };
  }
}