import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/barangay_model.dart';
import 'audit_log_controller.dart';

class BarangayController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId {
    return FirebaseAuth.instance.currentUser?.uid ?? 'unknown';
  }

  
  Future<void> addBarangay(
  String barangayName,
  String location,
  String captainName,
  String contactNumber,
  String email,
  int population,
  String status,
  Timestamp? dateEstablished,
) async {
  final doc = _db.collection('barangays').doc();

  final barangay = BarangayModel(
    id: doc.id,
    barangayName: barangayName,
    location: location,
    captainName: captainName,
    contactNumber: contactNumber,
    email: email,
    population: population,
    status: status,
    dateEstablished: dateEstablished,
  );

  await doc.set(barangay.toMap());

  await _auditLogController.logCreate(
    userId: _currentUserId,
    userRole: 'superAdmin',
    collectionName: AuditLogController.barangays,
    recordId: doc.id,
  );
}

  Stream<List<BarangayModel>> getBarangays() {
    return _db.collection('barangays').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BarangayModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }

  Future<void> updateBarangay(
  String id,
  String barangayName,
  String location,
  String captainName,
  String contactNumber,
  String email,
  int population,
  String status,
  Timestamp? dateEstablished,
) async {
  await _db.collection('barangays').doc(id).update({
    'barangayName': barangayName,
    'location': location,
    'captainName': captainName,
    'contactNumber': contactNumber,
    'email': email,
    'population': population,
    'status': status,
    'dateEstablished': dateEstablished,
  });

  await _auditLogController.logUpdate(
    userId: _currentUserId,
    userRole: 'superAdmin',
    collectionName: AuditLogController.barangays,
    recordId: id,
  );
}

  Future<void> deleteBarangay(String id) async {
    await _db.collection('barangays').doc(id).delete();

    await _auditLogController.logDelete(
      userId: _currentUserId,
      userRole: 'superAdmin',
      collectionName: AuditLogController.barangays,
      recordId: id,
    );
  }
}