// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class EmployeeModel {
  final String? uid;
  final String employeeId;
  final String lowercaseEmployeeId;
  final String name;
  final String email;
  final String password;
  final String designation;
  final String department;
  final String? subDepartment;
  final String mobileNumber;
  final String? profileImageUrl;
  final String gender;
  final DateTime dateOfJoining;
  final DateTime? dateOfBirth;
  final String role;
  final String address;
  final String about;
  final bool loginAllowed;
  final bool receiveEmailNotifications;
  final String skills;
  final String? employeeType;
  final Map<String, dynamic>? reportingTo;
  final String maritalStatus;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  EmployeeModel({
    this.uid,
    String? lowercaseEmployeeId,
    required this.employeeId,
    required this.name,
    required this.email,
    required this.password,
    required this.designation,
    required this.department,
    this.subDepartment,
    required this.mobileNumber,
    this.profileImageUrl,
    required this.gender,
    required this.dateOfJoining,
    this.dateOfBirth,
    required this.role,
    required this.address,
    required this.about,
    required this.loginAllowed,
    required this.receiveEmailNotifications,
    required this.skills,
    this.employeeType,
    this.reportingTo,
    required this.maritalStatus,
    this.isActive = true,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseEmployeeId = lowercaseEmployeeId ?? employeeId.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  EmployeeModel copyWith({
    String? uid,
    String? employeeId,
    String? lowercaseEmployeeId,
    String? name,
    String? email,
    String? password,
    String? designation,
    String? department,
    String? subDepartment,
    String? mobileNumber,
    String? profileImageUrl,
    String? gender,
    DateTime? dateOfJoining,
    DateTime? dateOfBirth,
    String? role,
    String? address,
    String? about,
    bool? loginAllowed,
    bool? receiveEmailNotifications,
    String? skills,
    String? employeeType,
    Map<String, dynamic>? reportingTo,
    String? maritalStatus,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmployeeModel(
      uid: uid ?? this.uid,
      employeeId: employeeId ?? this.employeeId,
      lowercaseEmployeeId: lowercaseEmployeeId ?? this.lowercaseEmployeeId,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      designation: designation ?? this.designation,
      department: department ?? this.department,
      subDepartment: subDepartment ?? this.subDepartment,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      gender: gender ?? this.gender,
      dateOfJoining: dateOfJoining ?? this.dateOfJoining,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      role: role ?? this.role,
      address: address ?? this.address,
      about: about ?? this.about,
      loginAllowed: loginAllowed ?? this.loginAllowed,
      receiveEmailNotifications:
          receiveEmailNotifications ?? this.receiveEmailNotifications,
      skills: skills ?? this.skills,
      employeeType: employeeType ?? this.employeeType,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'employeeId': employeeId,
      'lowercaseEmployeeId': lowercaseEmployeeId,
      'name': name,
      'email': email,
      'password': password,
      'designation': designation,
      'department': department,
      'subDepartment': subDepartment,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'gender': gender,
      'dateOfJoining': dateOfJoining.millisecondsSinceEpoch,
      'dateOfBirth': dateOfBirth?.millisecondsSinceEpoch,
      'role': role,
      'address': address,
      'about': about,
      'loginAllowed': loginAllowed,
      'receiveEmailNotifications': receiveEmailNotifications,
      'skills': skills,
      'employeeType': employeeType,
      'reportingTo': reportingTo,
      'maritalStatus': maritalStatus,
      'isActive': isActive,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'employeeId': employeeId,
      'lowercaseEmployeeId': lowercaseEmployeeId,
      'name': name,
      'email': email,
      'password': password,
      'designation': designation,
      'department': department,
      'subDepartment': subDepartment,
      'mobileNumber': mobileNumber,
      'profileImageUrl': profileImageUrl,
      'gender': gender,
      'dateOfJoining': dateOfJoining.millisecondsSinceEpoch,
      'dateOfBirth': dateOfBirth?.millisecondsSinceEpoch,
      'role': role,
      'address': address,
      'about': about,
      'loginAllowed': loginAllowed,
      'receiveEmailNotifications': receiveEmailNotifications,
      'skills': skills,
      'employeeType': employeeType,
      'reportingTo': reportingTo,
      'maritalStatus': maritalStatus,
      'isActive': isActive,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory EmployeeModel.fromMap(String uid, Map<String, dynamic> map) {
    return EmployeeModel(
      uid: uid,
      employeeId: map['employeeId'] as String,
      lowercaseEmployeeId: map['lowercaseEmployeeId'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      designation: map['designation'] as String,
      department: map['department'] as String,
      subDepartment: map['subDepartment'],
      mobileNumber: map['mobileNumber'] as String,
      profileImageUrl: map['profileImageUrl'] != null
          ? map['profileImageUrl'] as String
          : null,
      gender: map['gender'] as String,
      dateOfJoining:
          DateTime.fromMillisecondsSinceEpoch(map['dateOfJoining'] as int),
      dateOfBirth: map['dateOfBirth'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['dateOfBirth'] as int)
          : null,
      role: map['role'] as String,
      address: map['address'] as String,
      about: map['about'] as String,
      loginAllowed: map['loginAllowed'] as bool,
      receiveEmailNotifications: map['receiveEmailNotifications'] as bool,
      skills: map['skills'] as String,
      employeeType:
          map['employeeType'] != null ? map['employeeType'] as String : null,
      maritalStatus: map['maritalStatus'] as String,
      isActive: map['isActive'] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory EmployeeModel.fromJson(String uid, String source) =>
      EmployeeModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'EmployeeModel(..., reportingTo: $reportingTo, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant EmployeeModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.employeeId == employeeId &&
        other.lowercaseEmployeeId == lowercaseEmployeeId &&
        other.name == name &&
        other.email == email &&
        other.password == password &&
        other.designation == designation &&
        other.department == department &&
        other.subDepartment == subDepartment &&
        other.mobileNumber == mobileNumber &&
        other.profileImageUrl == profileImageUrl &&
        other.gender == gender &&
        other.dateOfJoining == dateOfJoining &&
        other.dateOfBirth == dateOfBirth &&
        other.role == role &&
        other.address == address &&
        other.about == about &&
        other.loginAllowed == loginAllowed &&
        other.receiveEmailNotifications == receiveEmailNotifications &&
        other.skills == skills &&
        other.employeeType == employeeType &&
        other.reportingTo == reportingTo &&
        other.maritalStatus == maritalStatus &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        employeeId.hashCode ^
        lowercaseEmployeeId.hashCode ^
        name.hashCode ^
        email.hashCode ^
        password.hashCode ^
        designation.hashCode ^
        department.hashCode ^
        subDepartment.hashCode ^
        mobileNumber.hashCode ^
        profileImageUrl.hashCode ^
        gender.hashCode ^
        dateOfJoining.hashCode ^
        dateOfBirth.hashCode ^
        role.hashCode ^
        address.hashCode ^
        about.hashCode ^
        loginAllowed.hashCode ^
        receiveEmailNotifications.hashCode ^
        skills.hashCode ^
        employeeType.hashCode ^
        maritalStatus.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
