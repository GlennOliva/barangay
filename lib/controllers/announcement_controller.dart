import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/announcement_model.dart';
import 'audit_log_controller.dart';

class AnnouncementController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';

  Future<void> addAnnouncement({
    required String title,
    required String content,
    required String barangayId,
  }) async {
    final doc = _db.collection('announcements').doc();

    final announcement = AnnouncementModel(
      id: doc.id,
      title: title,
      content: content,
      barangayId: barangayId,
      createdAt: DateTime.now(),
    );

    await doc.set(announcement.toMap());

    await _auditLogController.logCreate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.announcements,
      recordId: doc.id,
    );
  }

  Stream<List<AnnouncementModel>> getAnnouncements() {
    return _db
        .collection('announcements')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return AnnouncementModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }

  Future<void> deleteAnnouncement(String id) async {
    await _db.collection('announcements').doc(id).delete();

    await _auditLogController.logDelete(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.announcements,
      recordId: id,
    );
  }

  Future<void> updateAnnouncement({
  required String id,
  required String title,
  required String content,
  required String barangayId,
}) async {
  await _db.collection('announcements').doc(id).update({
    'title': title,
    'content': content,
    'barangayId': barangayId,
  });

  await _auditLogController.logUpdate(
    userId: _currentUserId,
    userRole: 'admin',
    collectionName: AuditLogController.announcements,
    recordId: id,
  );
}
}