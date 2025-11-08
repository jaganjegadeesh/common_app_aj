// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdminModel {
  final String? uid;
  final String adminId;
  final String lowercaseAdminId;
  final String name;
  final String email;
  final String password;
  final String mobileNumber;
  final String? profileImageUrl;
  final String gender;
  final DateTime? dateOfBirth;
  final String address;
  final String about;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  AdminModel({
    this.uid,
    String? lowercaseAdminId,
    required this.adminId,
    required this.name,
    required this.email,
    required this.password,
    required this.mobileNumber,
    this.profileImageUrl,
    required this.gender,
    this.dateOfBirth,
    required this.address,
    required this.about,
    this.isActive = true,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseAdminId = lowercaseAdminId ?? adminId.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  AdminModel copyWith({
    String? uid,
    String? adminId,
    String? lowercaseAdminId,
    String? name,
    String? email,
    String? password,
    String? mobileNumber,
    String? profileImageUrl,
    String? gender,
    DateTime? dateOfBirth,
    String? address,
    String? about,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AdminModel(
      uid: uid ?? this.uid,
      adminId: adminId ?? this.adminId,
      lowercaseAdminId: lowercaseAdminId ?? this.lowercaseAdminId,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      about: about ?? this.about,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminId': adminId,
      'lowercaseAdminId': lowercaseAdminId,
      'name': name,
      'email': email,
      'password': password,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'gender': gender,
      'dateOfBirth': dateOfBirth?.millisecondsSinceEpoch,
      'address': address,
      'about': about,
      'isActive': isActive,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'adminId': adminId,
      'lowercaseAdminId': lowercaseAdminId,
      'name': name,
      'email': email,
      'password': password,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'gender': gender,
      'dateOfBirth': dateOfBirth?.millisecondsSinceEpoch,
      'address': address,
      'about': about,
      'isActive': isActive,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory AdminModel.fromMap(String uid, Map<String, dynamic> map) {
    return AdminModel(
      uid: uid,
      adminId: map['adminId'] as String,
      lowercaseAdminId: map['lowercaseAdminId'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      mobileNumber: map['mobileNumber'] as String,
      profileImageUrl: map['profileImageUrl'] != null
          ? map['profileImageUrl'] as String
          : null,
      gender: map['gender'] as String,
      dateOfBirth: map['dateOfBirth'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['dateOfBirth'] as int)
          : null,
      address: map['address'] as String,
      about: map['about'] as String,
      isActive: map['isActive'] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory AdminModel.fromJson(String uid, String source) =>
      AdminModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdminModel(..., createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant AdminModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.adminId == adminId &&
        other.lowercaseAdminId == lowercaseAdminId &&
        other.name == name &&
        other.email == email &&
        other.password == password &&
        other.mobileNumber == mobileNumber &&
        other.profileImageUrl == profileImageUrl &&
        other.gender == gender &&
        other.dateOfBirth == dateOfBirth &&
        other.address == address &&
        other.about == about &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        adminId.hashCode ^
        lowercaseAdminId.hashCode ^
        name.hashCode ^
        email.hashCode ^
        password.hashCode ^
        mobileNumber.hashCode ^
        profileImageUrl.hashCode ^
        gender.hashCode ^
        dateOfBirth.hashCode ^
        address.hashCode ^
        about.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
