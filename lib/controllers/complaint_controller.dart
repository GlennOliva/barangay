import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/complaint_model.dart';
import 'audit_log_controller.dart';

class ComplaintController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';

  Future<void> addComplaint({
    required String residentId,
    required String title,
    required String description,
  }) async {
    final doc = _db.collection('complaints').doc();

    final complaint = ComplaintModel(
      id: doc.id,
      residentId: residentId,
      title: title,
      description: description,
      status: 'Pending',
      validationStatus: 'Pending',
      createdAt: DateTime.now(),
    );

    await doc.set(complaint.toMap());

    await _auditLogController.logCreate(
      userId: _currentUserId,
      userRole: 'resident',
      collectionName: AuditLogController.complaints,
      recordId: doc.id,
    );
  }

  Stream<List<ComplaintModel>> getComplaints() {
    return _db
        .collection('complaints')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ComplaintModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }

  Future<void> updateComplaintStatus(String id, String status) async {
    await _db.collection('complaints').doc(id).update({
      'status': status,
    });

    await _auditLogController.logUpdate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.complaints,
      recordId: id,
    );
  }

  Future<void> updateValidationStatus(String id, String status) async {
    await _db.collection('complaints').doc(id).update({
      'validationStatus': status,
    });

    await _auditLogController.logUpdate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.complaints,
      recordId: id,
    );
  }

  Future<void> deleteComplaint(String id) async {
    await _db.collection('complaints').doc(id).delete();

    await _auditLogController.logDelete(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.complaints,
      recordId: id,
    );
  }
}