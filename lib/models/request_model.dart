import 'package:cloud_firestore/cloud_firestore.dart';

class RequestModel {
  final String id;
  final String residentId;
  final String documentType;
  final String purpose;
  final String status;
  final String validationStatus;
  final DateTime createdAt;

  RequestModel({
    required this.id,
    required this.residentId,
    required this.documentType,
    required this.purpose,
    required this.status,
    required this.validationStatus,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'residentId': residentId,
      'documentType': documentType,
      'purpose': purpose,
      'status': status,
      'validationStatus': validationStatus,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory RequestModel.fromMap(Map<String, dynamic> map) {
    return RequestModel(
      id: map['id'] ?? '',
      residentId: map['residentId'] ?? '',
      documentType: map['documentType'] ?? '',
      purpose: map['purpose'] ?? '',
      status: map['status'] ?? 'Pending',
      validationStatus: map['validationStatus'] ?? 'Pending',
      createdAt: _parseDate(map['createdAt']),
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();

    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }

    return DateTime.now();
  }
}