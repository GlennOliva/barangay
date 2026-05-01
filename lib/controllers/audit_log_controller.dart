import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/audit_log_model.dart';

class AuditLogController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String announcements = 'announcements';
  static const String auditLogs = 'audit_logs';
  static const String barangays = 'barangays';
  static const String complaints = 'complaints';
  static const String reports = 'reports';
  static const String requests = 'requests';
  static const String residents = 'residents';
  static const String users = 'users';

  Future<void> logAction({
    required String userId,
    required String userRole,
    required String action,
    required String collectionName,
    required String recordId,
    String description = '',
  }) async {
    final doc = _db.collection(auditLogs).doc();

    final log = AuditLogModel(
      id: doc.id,
      userId: userId,
      userRole: userRole,
      action: action,
      collectionName: collectionName,
      recordId: recordId,
      createdAt: DateTime.now(),
    );

    await doc.set({
      ...log.toMap(),
      'id': doc.id,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> logCreate({
    required String userId,
    required String userRole,
    required String collectionName,
    required String recordId,
  }) async {
    await logAction(
      userId: userId,
      userRole: userRole,
      action: 'Created record',
      collectionName: collectionName,
      recordId: recordId,
      description: 'Created a new record in $collectionName',
    );
  }

  Future<void> logUpdate({
    required String userId,
    required String userRole,
    required String collectionName,
    required String recordId,
  }) async {
    await logAction(
      userId: userId,
      userRole: userRole,
      action: 'Updated record',
      collectionName: collectionName,
      recordId: recordId,
      description: 'Updated a record in $collectionName',
    );
  }

  Future<void> logDelete({
    required String userId,
    required String userRole,
    required String collectionName,
    required String recordId,
  }) async {
    await logAction(
      userId: userId,
      userRole: userRole,
      action: 'Deleted record',
      collectionName: collectionName,
      recordId: recordId,
      description: 'Deleted a record from $collectionName',
    );
  }

  Stream<List<AuditLogModel>> getLogs() {
    return _db
        .collection(auditLogs)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return AuditLogModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }
}