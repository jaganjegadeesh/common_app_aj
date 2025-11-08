import 'dart:convert';
import 'package:flutter/foundation.dart';

class RoleModel {
  final String? uid;
  final String name;
  final String lowercaseName;
  final String description;
  final Map<String, bool> permissions;
  final DateTime createdAt;
  final DateTime updatedAt;

  RoleModel({
    this.uid,
    required this.name,
    String? lowercaseName,
    required this.description,
    required this.permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseName = lowercaseName ?? name.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  RoleModel copyWith({
    String? uid,
    String? name,
    String? lowercaseName,
    String? description,
    Map<String, bool>? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RoleModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      lowercaseName: lowercaseName ?? this.lowercaseName,
      description: description ?? this.description,
      permissions: permissions ?? this.permissions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'permissions': permissions,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'permissions': permissions,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory RoleModel.fromMap(String uid, Map<String, dynamic> map) {
    return RoleModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      permissions: Map<String, bool>.from(map['permissions'] ?? {}),
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int)
          : null,
    );
  }
  factory RoleModel.fromRefMap(String uid, Map<String, dynamic> map) {
    return RoleModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      permissions: Map<String, bool>.from(map['permissions'] ?? {}),
    );
  }

  String toJson() => json.encode(toMap());

  factory RoleModel.fromJson(String uid, String source) =>
      RoleModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RoleModel(uid: $uid, name: $name, lowercaseName: $lowercaseName, description: $description, permissions: $permissions, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant RoleModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.lowercaseName == lowercaseName &&
        other.description == description &&
        mapEquals(other.permissions, permissions) &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        name.hashCode ^
        lowercaseName.hashCode ^
        description.hashCode ^
        permissions.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
