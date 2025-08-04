import 'package:cloud_firestore/cloud_firestore.dart';

class SkillModel {
  final String skillId;
  final String name;
  final String category;
  final String description;
  final String icon;
  final bool isActive;

  SkillModel({
    required this.skillId,
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
    required this.isActive,
  });

  // Firestore'dan verileri SkillModel'e dönüştürme
  factory SkillModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return SkillModel(
      skillId: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      icon: data['icon'] ?? '',
      isActive: data['isActive'] ?? true,
    );
  }

  // SkillModel'i Firestore formatına dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'icon': icon,
      'isActive': isActive,
    };
  }

  // Kategori enum'ları
  static List<String> categories = [
    'teknik',
    'mutfak',
    'eğitim',
    'spor_sağlık',
    'sanat_hobi',
    'çocuk_bakımı',
    'evcil_hayvan',
  ];

  // Kategori simgeleri
  static Map<String, String> categoryIcons = {
    'teknik': '🔧',
    'mutfak': '🍳',
    'eğitim': '📚',
    'spor_sağlık': '🏃‍♀️',
    'sanat_hobi': '🎨',
    'çocuk_bakımı': '👶',
    'evcil_hayvan': '🐕',
  };

  // Kategori isimleri
  static Map<String, String> categoryNames = {
    'teknik': 'Teknik',
    'mutfak': 'Mutfak',
    'eğitim': 'Eğitim',
    'spor_sağlık': 'Spor & Sağlık',
    'sanat_hobi': 'Sanat & Hobi',
    'çocuk_bakımı': 'Çocuk Bakımı',
    'evcil_hayvan': 'Evcil Hayvan',
  };

  // Kategori açıklamaları
  static Map<String, String> categoryDescriptions = {
    'teknik': 'Elektrik, tesisatçılık, bilgisayar tamiri',
    'mutfak': 'Yemek yapma, pasta, konserve',
    'eğitim': 'Dil öğretimi, müzik, ders verme',
    'spor_sağlık': 'Antrenörlük, masaj, yoga',
    'sanat_hobi': 'Resim, el işi, fotoğrafçılık',
    'çocuk_bakımı': 'Bebek bakımı, oyun arkadaşlığı',
    'evcil_hayvan': 'Köpek gezdirme, bakım',
  };
}