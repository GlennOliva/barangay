class ResidentModel {
  final String id;
  final String fullName;
  final String address;
  final String contactNumber;
  final String barangayId;

  ResidentModel({
    required this.id,
    required this.fullName,
    required this.address,
    required this.contactNumber,
    required this.barangayId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'address': address,
      'contactNumber': contactNumber,
      'barangayId': barangayId,
    };
  }

  factory ResidentModel.fromMap(Map<String, dynamic> map) {
    return ResidentModel(
      id: map['id'] ?? '',
      fullName: map['fullName'] ?? '',
      address: map['address'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      barangayId: map['barangayId'] ?? '',
    );
  }
}