import 'package:cloud_firestore/cloud_firestore.dart';

class AuditLogModel {
  final String id;
  final String userId;
  final String userRole;
  final String action;
  final String collectionName;
  final String recordId;
  final DateTime createdAt;

  AuditLogModel({
    required this.id,
    required this.userId,
    required this.userRole,
    required this.action,
    required this.collectionName,
    required this.recordId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'userRole': userRole,
      'action': action,
      'collectionName': collectionName,
      'recordId': recordId,
      'createdAt': Timestamp.fromDate(createdAt), // ✅ FIXED
    };
  }

  factory AuditLogModel.fromMap(Map<String, dynamic> map) {
    return AuditLogModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      userRole: map['userRole'] ?? '',
      action: map['action'] ?? '',
      collectionName: map['collectionName'] ?? '',
      recordId: map['recordId'] ?? '',
      createdAt: _parseDate(map['createdAt']), // ✅ FIXED
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();

    if (value is Timestamp) {
      return value.toDate(); // 🔥 handles Firestore Timestamp
    }

    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }

    return DateTime.now();
  }
}