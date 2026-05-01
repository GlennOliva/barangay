import 'package:cloud_firestore/cloud_firestore.dart';

class ReportModel {
  final String id;
  final String reportType;
  final String generatedBy;
  final String barangayId;
  final int totalRequests;
  final int approvedRequests;
  final int rejectedRequests;
  final int pendingRequests;
  final int totalComplaints;
  final int approvedComplaints;
  final int rejectedComplaints;
  final int pendingComplaints;
  final DateTime createdAt;

  ReportModel({
    required this.id,
    required this.reportType,
    required this.generatedBy,
    required this.barangayId,
    required this.totalRequests,
    required this.approvedRequests,
    required this.rejectedRequests,
    required this.pendingRequests,
    required this.totalComplaints,
    required this.approvedComplaints,
    required this.rejectedComplaints,
    required this.pendingComplaints,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'reportType': reportType,
      'generatedBy': generatedBy,
      'barangayId': barangayId,
      'totalRequests': totalRequests,
      'approvedRequests': approvedRequests,
      'rejectedRequests': rejectedRequests,
      'pendingRequests': pendingRequests,
      'totalComplaints': totalComplaints,
      'approvedComplaints': approvedComplaints,
      'rejectedComplaints': rejectedComplaints,
      'pendingComplaints': pendingComplaints,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory ReportModel.fromMap(Map<String, dynamic> map) {
    return ReportModel(
      id: map['id'] ?? '',
      reportType: map['reportType'] ?? '',
      generatedBy: map['generatedBy'] ?? '',
      barangayId: map['barangayId'] ?? '',
      totalRequests: map['totalRequests'] ?? 0,
      approvedRequests: map['approvedRequests'] ?? 0,
      rejectedRequests: map['rejectedRequests'] ?? 0,
      pendingRequests: map['pendingRequests'] ?? 0,
      totalComplaints: map['totalComplaints'] ?? 0,
      approvedComplaints: map['approvedComplaints'] ?? 0,
      rejectedComplaints: map['rejectedComplaints'] ?? 0,
      pendingComplaints: map['pendingComplaints'] ?? 0,
      createdAt: _parseDate(map['createdAt']),
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    return DateTime.now();
  }
}