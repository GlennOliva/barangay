import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/request_model.dart';
import 'audit_log_controller.dart';

class RequestController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';

  Future<void> addRequest({
    required String residentId,
    required String documentType,
    required String purpose,
  }) async {
    final doc = _db.collection('requests').doc();

    final request = RequestModel(
      id: doc.id,
      residentId: residentId,
      documentType: documentType,
      purpose: purpose,
      status: 'Pending',
      validationStatus: 'Pending',
      createdAt: DateTime.now(),
    );

    await doc.set(request.toMap());

    await _auditLogController.logCreate(
      userId: _currentUserId,
      userRole: 'resident',
      collectionName: AuditLogController.requests,
      recordId: doc.id,
    );
  }

  Stream<List<RequestModel>> getRequests() {
    return _db
        .collection('requests')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return RequestModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }

  Future<void> updateRequestStatus(String id, String status) async {
    await _db.collection('requests').doc(id).update({'status': status});

    await _auditLogController.logUpdate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.requests,
      recordId: id,
    );
  }

  Future<void> updateValidationStatus(String id, String status) async {
    await _db.collection('requests').doc(id).update({
      'validationStatus': status,
    });

    await _auditLogController.logUpdate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.requests,
      recordId: id,
    );
  }

  Future<void> deleteRequest(String id) async {
    await _db.collection('requests').doc(id).delete();

    await _auditLogController.logDelete(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.requests,
      recordId: id,
    );
  }
}