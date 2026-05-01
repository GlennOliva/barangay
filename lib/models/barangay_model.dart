import 'package:cloud_firestore/cloud_firestore.dart';

class BarangayModel {
  final String id;
  final String barangayName;
  final String location;
  final String captainName;
  final String contactNumber;
  final String email;
  final int population;
  final String status;
  final Timestamp? dateEstablished;

  BarangayModel({
    required this.id,
    required this.barangayName,
    required this.location,
    required this.captainName,
    required this.contactNumber,
    required this.email,
    required this.population,
    required this.status,
    this.dateEstablished,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'barangayName': barangayName,
      'location': location,
      'captainName': captainName,
      'contactNumber': contactNumber,
      'email': email,
      'population': population,
      'status': status,
      'dateEstablished': dateEstablished,
    };
  }

  factory BarangayModel.fromMap(Map<String, dynamic> map) {
    return BarangayModel(
      id: map['id'] ?? '',
      barangayName: map['barangayName'] ?? '',
      location: map['location'] ?? '',
      captainName: map['captainName'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      email: map['email'] ?? '',
      population: map['population'] ?? 0,
      status: map['status'] ?? 'Active',
      dateEstablished: map['dateEstablished'],
    );
  }
}