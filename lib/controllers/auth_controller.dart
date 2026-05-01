import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';
import 'audit_log_controller.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String role,
    required String barangayId,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = UserModel(
      uid: credential.user!.uid,
      fullName: fullName,
      email: email,
      role: role,
      barangayId: barangayId,
    );

    await _db.collection('users').doc(user.uid).set(user.toMap());

    await _auditLogController.logCreate(
      userId: user.uid,
      userRole: role,
      collectionName: AuditLogController.users,
      recordId: user.uid,
    );
  }

  Future<UserModel?> loginUser({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final doc = await _db.collection('users').doc(credential.user!.uid).get();

    if (!doc.exists) return null;

    final user = UserModel.fromMap({
      ...doc.data()!,
      'uid': credential.user!.uid,
    });

    await _auditLogController.logAction(
      userId: user.uid,
      userRole: user.role,
      action: 'User logged in',
      collectionName: AuditLogController.users,
      recordId: user.uid,
      description: '${user.fullName} logged in',
    );

    return user;
  }

  Future<void> logout() async {
    final currentUser = _auth.currentUser;

    if (currentUser != null) {
      final doc = await _db.collection('users').doc(currentUser.uid).get();

      String role = 'unknown';
      String fullName = currentUser.email ?? 'Unknown user';

      if (doc.exists && doc.data() != null) {
        final user = UserModel.fromMap({
          ...doc.data()!,
          'uid': currentUser.uid,
        });

        role = user.role;
        fullName = user.fullName;
      }

      await _auditLogController.logAction(
        userId: currentUser.uid,
        userRole: role,
        action: 'User logged out',
        collectionName: AuditLogController.users,
        recordId: currentUser.uid,
        description: '$fullName logged out',
      );
    }

    await _auth.signOut();
  }
}