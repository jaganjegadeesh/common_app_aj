// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SubDepartmentModel {
  final String? uid;
  final String name;
  final String lowercaseName;
  final String description;
  final String department;
  final DateTime createdAt;
  final DateTime updatedAt;

  SubDepartmentModel({
    this.uid,
    required this.name,
    String? lowercaseName,
    required this.description,
    required this.department,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseName = lowercaseName ?? name.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  SubDepartmentModel copyWith({
    String? uid,
    String? name,
    String? lowercaseName,
    String? description,
    String? department,
    String? departmentName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SubDepartmentModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      lowercaseName: lowercaseName ?? this.lowercaseName,
      description: description ?? this.description,
      department: department ?? this.department,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'department': department,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'department': department,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory SubDepartmentModel.fromMap(String uid, Map<String, dynamic> map) {
    return SubDepartmentModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      department: map['department'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  factory SubDepartmentModel.fromRefMap(String uid, Map<String, dynamic> map) {
    return SubDepartmentModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      department: map['department'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SubDepartmentModel.fromJson(String uid, String source) =>
      SubDepartmentModel.fromMap(
          uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SubDepartmentModel(uid: $uid, name: $name, lowercaseName: $lowercaseName, description: $description, department: $department, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant SubDepartmentModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.lowercaseName == lowercaseName &&
        other.description == description &&
        other.department == department &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        name.hashCode ^
        lowercaseName.hashCode ^
        description.hashCode ^
        department.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
