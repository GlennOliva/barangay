class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String role;
  final String barangayId;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.role,
    required this.barangayId,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'role': role,
      'barangayId': barangayId,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? '',
      barangayId: map['barangayId'] ?? '',
    );
  }
}