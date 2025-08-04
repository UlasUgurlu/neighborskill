import 'package:cloud_firestore/cloud_firestore.dart';

class MatchModel {
  final String matchId;
  final String user1;
  final String user2;
  final String skill1;
  final String skill2;
  final MatchStatus status;
  final List<MessageModel> messages;
  final AgreementModel? agreement;
  final DateTime createdAt;

  MatchModel({
    required this.matchId,
    required this.user1,
    required this.user2,
    required this.skill1,
    required this.skill2,
    required this.status,
    required this.messages,
    this.agreement,
    required this.createdAt,
  });

  // Firestore'dan verileri MatchModel'e dönüştürme
  factory MatchModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    // Mesajları dönüştür
    List<MessageModel> messagesList = [];
    if (data['messages'] != null) {
      for (var message in data['messages']) {
        messagesList.add(MessageModel.fromMap(message));
      }
    }
    
    return MatchModel(
      matchId: doc.id,
      user1: data['user1'] ?? '',
      user2: data['user2'] ?? '',
      skill1: data['skill1'] ?? '',
      skill2: data['skill2'] ?? '',
      status: _getStatusFromString(data['status'] ?? 'pending'),
      messages: messagesList,
      agreement: data['agreement'] != null 
          ? AgreementModel.fromMap(data['agreement']) 
          : null,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // MatchModel'i Firestore formatına dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'user1': user1,
      'user2': user2,
      'skill1': skill1,
      'skill2': skill2,
      'status': status.toString().split('.').last,
      'messages': messages.map((message) => message.toMap()).toList(),
      'agreement': agreement?.toMap(),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Status string'ini enum'a dönüştür
  static MatchStatus _getStatusFromString(String status) {
    switch (status) {
      case 'pending':
        return MatchStatus.pending;
      case 'accepted':
        return MatchStatus.accepted;
      case 'completed':
        return MatchStatus.completed;
      case 'cancelled':
        return MatchStatus.cancelled;
      default:
        return MatchStatus.pending;
    }
  }
}

// Match durumu için enum
enum MatchStatus {
  pending,    // Beklemede
  accepted,   // Kabul edildi
  completed,  // Tamamlandı
  cancelled   // İptal edildi
}

// Anlaşma modeli
class AgreementModel {
  final String duration;
  final String location;
  final DateTime date;

  AgreementModel({
    required this.duration,
    required this.location,
    required this.date,
  });

  // Map'ten AgreementModel'e dönüştürme
  factory AgreementModel.fromMap(Map<String, dynamic> map) {
    return AgreementModel(
      duration: map['duration'] ?? '',
      location: map['location'] ?? '',
      date: (map['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // AgreementModel'i Map'e dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'duration': duration,
      'location': location,
      'date': Timestamp.fromDate(date),
    };
  }
}

// Mesaj modeli
class MessageModel {
  final String senderId;
  final String content;
  final DateTime timestamp;
  final bool isRead;

  MessageModel({
    required this.senderId,
    required this.content,
    required this.timestamp,
    required this.isRead,
  });

  // Map'ten MessageModel'e dönüştürme
  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      senderId: map['senderId'] ?? '',
      content: map['content'] ?? '',
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isRead: map['isRead'] ?? false,
    );
  }

  // MessageModel'i Map'e dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'content': content,
      'timestamp': Timestamp.fromDate(timestamp),
      'isRead': isRead,
    };
  }
}