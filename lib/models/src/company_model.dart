// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CompanyModel {
  final String companyId;
  final String name;
  final String mobileNumber;
  final String? profileImageUrl;
  final String address;
  final String about;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  CompanyModel({
    required this.companyId,
    required this.name,
    required this.mobileNumber,
    this.profileImageUrl,
    required this.address,
    required this.about,
    this.isActive = true,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  CompanyModel copyWith({
    String? companyId,
    String? name,
    String? mobileNumber,
    String? profileImageUrl,
    String? address,
    String? about,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CompanyModel(
      companyId: companyId ?? this.companyId,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      address: address ?? this.address,
      about: about ?? this.about,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'companyId': companyId,
      'name': name,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'address': address,
      'about': about,
      'isActive': isActive,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'companyId': companyId,
      'name': name,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'address': address,
      'about': about,
      'isActive': isActive,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory CompanyModel.fromMap(String uid, Map<String, dynamic> map) {
    return CompanyModel(
      companyId: map['companyId'] as String,
      name: map['name'] as String,
      mobileNumber: map['mobileNumber'] as String,
      profileImageUrl: map['profileImageUrl'] != null
          ? map['profileImageUrl'] as String
          : null,
      address: map['address'] as String,
      about: map['about'] as String,
      isActive: map['isActive'] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory CompanyModel.fromJson(String uid, String source) =>
      CompanyModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CompanyModel(..., createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant CompanyModel other) {
    if (identical(this, other)) return true;

    return 
        other.companyId == companyId &&
        other.name == name &&
        other.mobileNumber == mobileNumber &&
        other.profileImageUrl == profileImageUrl &&
        other.address == address &&
        other.about == about &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return 
        companyId.hashCode ^
        name.hashCode ^
        mobileNumber.hashCode ^
        profileImageUrl.hashCode ^
        address.hashCode ^
        about.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
