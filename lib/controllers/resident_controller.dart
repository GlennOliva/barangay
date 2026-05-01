import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/resident_model.dart';
import 'audit_log_controller.dart';

class ResidentController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';

  Future<void> addResident({
    required String fullName,
    required String address,
    required String contactNumber,
    required String barangayId,
  }) async {
    final doc = _db.collection('residents').doc();

    final resident = ResidentModel(
      id: doc.id,
      fullName: fullName,
      address: address,
      contactNumber: contactNumber,
      barangayId: barangayId,
    );

    await doc.set(resident.toMap());

    await _auditLogController.logCreate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.residents,
      recordId: doc.id,
    );
  }

  Stream<List<ResidentModel>> getResidents() {
  return _db.collection('residents').snapshots().map((snapshot) {
    return snapshot.docs.map((doc) {
      return ResidentModel.fromMap({
        ...doc.data(),
        'id': doc.id,
      });
    }).toList();
  });
}

  Future<void> updateResident({
    required String id,
    required String fullName,
    required String address,
    required String contactNumber,
  }) async {
    await _db.collection('residents').doc(id).update({
      'fullName': fullName,
      'address': address,
      'contactNumber': contactNumber,
    });

    await _auditLogController.logUpdate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.residents,
      recordId: id,
    );
  }

  Future<void> deleteResident(String id) async {
    await _db.collection('residents').doc(id).delete();

    await _auditLogController.logDelete(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.residents,
      recordId: id,
    );
  }
}