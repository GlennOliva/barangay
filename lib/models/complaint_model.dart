import 'package:cloud_firestore/cloud_firestore.dart';

class ComplaintModel {
  final String id;
  final String residentId;
  final String title;
  final String description;
  final String status;
  final String validationStatus;
  final DateTime createdAt;

  ComplaintModel({
    required this.id,
    required this.residentId,
    required this.title,
    required this.description,
    required this.status,
    required this.validationStatus,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'residentId': residentId,
      'title': title,
      'description': description,
      'status': status,
      'validationStatus': validationStatus,
      'createdAt': Timestamp.fromDate(createdAt), // ✅ FIXED
    };
  }

  factory ComplaintModel.fromMap(Map<String, dynamic> map) {
    return ComplaintModel(
      id: map['id'] ?? '',
      residentId: map['residentId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      status: map['status'] ?? 'Pending',
      validationStatus: map['validationStatus'] ?? 'Pending',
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