import 'package:flutter/material.dart';

import '../views/auth/login_page.dart';
import '../views/auth/register_page.dart';

import '../views/super_admin/super_admin_dashboard.dart';
import '../views/super_admin/manage_barangay_page.dart';
import '../views/super_admin/manage_barangay_admin_page.dart';
import '../views/super_admin/reports_page.dart';
import '../views/super_admin/audit_logs_page.dart';

import '../views/barangay_admin/barangay_admin_dashboard.dart';
import '../views/barangay_admin/manage_residents_page.dart';
import '../views/barangay_admin/manage_requests_page.dart';
import '../views/barangay_admin/manage_complaints_page.dart';
import '../views/barangay_admin/manage_annoucements_page.dart';
import '../views/barangay_admin/generate_reports_page.dart';

import '../views/resident/resident_dashboard.dart';
import '../views/resident/manage_request_page.dart';
import '../views/resident/manage_complaint_page.dart';
import '../views/resident/view_announcements_page.dart';
import '../views/resident/track_request_status_page.dart';

import '../views/purok_admin/purok_admin_dashboard.dart';
import '../views/purok_admin/validate_requests_page.dart';
import '../views/purok_admin/validate_complaints_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/login': (_) => const LoginPage(),
    '/register': (_) => const RegisterPage(),

    '/super-admin-dashboard': (_) => const SuperAdminDashboard(),
    '/manage-barangay': (_) => const ManageBarangayPage(),
    '/manage-barangay-admin': (_) => const ManageBarangayAdminPage(),
    '/reports': (_) => ReportsPage(),
    '/audit-logs': (_) => AuditLogsPage(),

    '/barangay-admin-dashboard': (_) => const BarangayAdminDashboard(),
    '/manage-residents': (_) => const ManageResidentsPage(),
    '/manage-requests': (_) => const ManageRequestsPage(),
    '/manage-complaints': (_) => const ManageComplaintsPage(),
    '/manage-announcements': (_) => const ManageAnnouncementsPage(),
    '/generate-reports': (_) => GenerateReportsPage(),

    '/resident-dashboard': (_) => const ResidentDashboard(),
    '/resident-request': (_) => const ManageRequestPage(),
    '/resident-complaint': (_) => const ManageComplaintPage(),
    '/view-announcements': (_) => const ViewAnnouncementsPage(),
    '/track-request-status': (_) => const TrackRequestStatusPage(),

    '/purok-admin-dashboard': (_) => const PurokAdminDashboard(),
    '/validate-requests': (_) => const ValidateRequestsPage(),
    '/validate-complaints': (_) => const ValidateComplaintsPage(),
  };
}