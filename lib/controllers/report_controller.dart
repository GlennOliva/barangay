import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/report_model.dart';
import 'audit_log_controller.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ReportController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuditLogController _auditLogController = AuditLogController();

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';

  Future<void> generateReport({
    required String reportType,
    String barangayId = 'all',
  }) async {
    final requestsSnapshot = await _db.collection('requests').get();
    final complaintsSnapshot = await _db.collection('complaints').get();

    int approvedRequests = 0;
    int rejectedRequests = 0;
    int pendingRequests = 0;

    for (var doc in requestsSnapshot.docs) {
      final status = doc.data()['status'] ?? '';

      if (status == 'Approved') approvedRequests++;
      if (status == 'Rejected') rejectedRequests++;
      if (status == 'Pending') pendingRequests++;
    }

    int approvedComplaints = 0;
    int rejectedComplaints = 0;
    int pendingComplaints = 0;

    for (var doc in complaintsSnapshot.docs) {
      final status = doc.data()['status'] ?? '';

      if (status == 'Approved') approvedComplaints++;
      if (status == 'Rejected') rejectedComplaints++;
      if (status == 'Pending') pendingComplaints++;
    }

    final docRef = _db.collection('reports').doc();

    final report = ReportModel(
      id: docRef.id,
      reportType: reportType,
      generatedBy: _currentUserId,
      barangayId: barangayId,
      totalRequests: requestsSnapshot.docs.length,
      approvedRequests: approvedRequests,
      rejectedRequests: rejectedRequests,
      pendingRequests: pendingRequests,
      totalComplaints: complaintsSnapshot.docs.length,
      approvedComplaints: approvedComplaints,
      rejectedComplaints: rejectedComplaints,
      pendingComplaints: pendingComplaints,
      createdAt: DateTime.now(),
    );

    await docRef.set({
      ...report.toMap(),
      'id': docRef.id,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await _auditLogController.logCreate(
      userId: _currentUserId,
      userRole: 'admin',
      collectionName: AuditLogController.reports,
      recordId: docRef.id,
    );
  }

  Stream<List<ReportModel>> getReports() {
    return _db
        .collection('reports')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ReportModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }

  Stream<Map<String, int>> getSystemReportCounts() {
  return _db.collection('requests').snapshots().asyncMap((requestsSnapshot) async {
    final complaintsSnapshot = await _db.collection('complaints').get();
    final barangaysSnapshot = await _db.collection('barangays').get();
    final usersSnapshot = await _db.collection('users').get();

    int approvedRequests = 0;
    int rejectedRequests = 0;
    int pendingRequests = 0;

    for (var doc in requestsSnapshot.docs) {
      final status = doc.data()['status'] ?? '';

      if (status == 'Approved') approvedRequests++;
      if (status == 'Rejected') rejectedRequests++;
      if (status == 'Pending') pendingRequests++;
    }

    int totalBarangayAdmins = 0;
    int totalResidents = 0;

    for (var doc in usersSnapshot.docs) {
      final role = doc.data()['role'] ?? '';

      if (role == 'barangayAdmin') totalBarangayAdmins++;
      if (role == 'resident') totalResidents++;
    }

    return {
      'Total Barangays': barangaysSnapshot.docs.length,
      'Total Barangay Admins': totalBarangayAdmins,
      'Total Residents': totalResidents,
      'Total Requests': requestsSnapshot.docs.length,
      'Total Complaints': complaintsSnapshot.docs.length,
      'Approved Requests': approvedRequests,
      'Rejected Requests': rejectedRequests,
      'Pending Requests': pendingRequests,
    };
  });
}

Future<void> exportSystemReportPdf() async {
  final barangaysSnapshot = await _db.collection('barangays').get();

  final currentUserDoc =
      await _db.collection('users').doc(_currentUserId).get();

  final generatedBy =
      currentUserDoc.data()?['fullName'] ??
      currentUserDoc.data()?['fullname'] ??
      'Unknown User';

  final allUsersSnapshot = await _db.collection('users').get();
  final requestsSnapshot = await _db.collection('requests').get();
  final complaintsSnapshot = await _db.collection('complaints').get();
  final announcementsSnapshot = await _db.collection('announcements').get();

  int totalBarangayAdmins = 0;
  int totalResidents = 0;

  for (var doc in allUsersSnapshot.docs) {
    final role = doc.data()['role'] ?? '';

    if (role == 'barangayAdmin') totalBarangayAdmins++;
    if (role == 'resident') totalResidents++;
  }

  int approvedRequests = 0;
  int rejectedRequests = 0;
  int pendingRequests = 0;

  for (var doc in requestsSnapshot.docs) {
    final status = doc.data()['status'] ?? '';

    if (status == 'Approved') approvedRequests++;
    if (status == 'Rejected') rejectedRequests++;
    if (status == 'Pending') pendingRequests++;
  }

  int approvedComplaints = 0;
  int rejectedComplaints = 0;
  int pendingComplaints = 0;

  for (var doc in complaintsSnapshot.docs) {
    final status = doc.data()['status'] ?? '';

    if (status == 'Approved') approvedComplaints++;
    if (status == 'Rejected') rejectedComplaints++;
    if (status == 'Pending') pendingComplaints++;
  }

  final pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Center(
          child: pw.Text(
            'System Barangay Report',
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ),

        pw.SizedBox(height: 10),

        pw.Text('Generated By: $generatedBy'),
        pw.Text('Date Generated: ${DateTime.now()}'),

        pw.SizedBox(height: 25),

        pw.Text(
          'Overall Summary',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),

        pw.SizedBox(height: 10),

        pw.Table.fromTextArray(
          headers: ['Category', 'Total'],
          data: [
            ['Total Barangays', barangaysSnapshot.docs.length.toString()],
            ['Total Barangay Admins', totalBarangayAdmins.toString()],
            ['Total Residents', totalResidents.toString()],
            ['Total Requests', requestsSnapshot.docs.length.toString()],
            ['Total Complaints', complaintsSnapshot.docs.length.toString()],
            [
              'Total Announcements',
              announcementsSnapshot.docs.length.toString(),
            ],
          ],
        ),

        pw.SizedBox(height: 25),

        pw.Text(
          'Request Summary',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),

        pw.SizedBox(height: 10),

        pw.Table.fromTextArray(
          headers: ['Status', 'Count'],
          data: [
            ['Approved Requests', approvedRequests.toString()],
            ['Rejected Requests', rejectedRequests.toString()],
            ['Pending Requests', pendingRequests.toString()],
          ],
        ),

        pw.SizedBox(height: 25),

        pw.Text(
          'Complaint Summary',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),

        pw.SizedBox(height: 10),

        pw.Table.fromTextArray(
          headers: ['Status', 'Count'],
          data: [
            ['Approved Complaints', approvedComplaints.toString()],
            ['Rejected Complaints', rejectedComplaints.toString()],
            ['Pending Complaints', pendingComplaints.toString()],
          ],
        ),

        pw.SizedBox(height: 25),

        pw.Text(
          'Barangay List',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),

        pw.SizedBox(height: 10),

        pw.Table.fromTextArray(
          headers: [
            'Barangay Name',
            'Captain',
            'Population',
            'Location',
            'Status',
            'Date Established',
          ],
          data: barangaysSnapshot.docs.map((doc) {
            final data = doc.data();

            final dateEstablished = data['dateEstablished'];

            String formattedDate = '';

            if (dateEstablished is Timestamp) {
              formattedDate =
                  dateEstablished.toDate().toString().split(' ')[0];
            }

            return [
              data['name'] ?? data['barangayName'] ?? '',
              data['captainName'] ?? '',
              data['population']?.toString() ?? '',
              data['location'] ?? '',
              data['status'] ?? '',
              formattedDate,
            ];
          }).toList(),
        ),
      ],
    ),
  );

  await Printing.layoutPdf(
    onLayout: (format) async => pdf.save(),
  );

  final docRef = _db.collection('reports').doc();

  await docRef.set({
    'id': docRef.id,
    'reportType': 'System Barangay Report',
    'generatedBy': generatedBy,
    'generatedById': _currentUserId,
    'barangayId': 'all',
    'totalRequests': requestsSnapshot.docs.length,
    'approvedRequests': approvedRequests,
    'rejectedRequests': rejectedRequests,
    'pendingRequests': pendingRequests,
    'totalComplaints': complaintsSnapshot.docs.length,
    'approvedComplaints': approvedComplaints,
    'rejectedComplaints': rejectedComplaints,
    'pendingComplaints': pendingComplaints,
    'createdAt': FieldValue.serverTimestamp(),
  });

  await _auditLogController.logCreate(
    userId: _currentUserId,
    userRole: 'admin',
    collectionName: AuditLogController.reports,
    recordId: docRef.id,
  );
}

}

