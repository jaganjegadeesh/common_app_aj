// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class LeadCategoryModel {
  final String? uid;
  final String name;
  final String lowercaseName;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  LeadCategoryModel({
    this.uid,
    required this.name,
    String? lowercaseName,
    required this.description,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseName = lowercaseName ?? name.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  LeadCategoryModel copyWith({
    String? uid,
    String? name,
    String? lowercaseName,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LeadCategoryModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      lowercaseName: lowercaseName ?? this.lowercaseName,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory LeadCategoryModel.fromMap(String uid, Map<String, dynamic> map) {
    return LeadCategoryModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  factory LeadCategoryModel.fromRefMap(String uid, Map<String, dynamic> map) {
    return LeadCategoryModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LeadCategoryModel.fromJson(String uid, String source) =>
      LeadCategoryModel.fromMap(
          uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'LeadCategoryModel(uid: $uid, name: $name, lowercaseName: $lowercaseName, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant LeadCategoryModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.lowercaseName == lowercaseName &&
        other.description == description &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        name.hashCode ^
        lowercaseName.hashCode ^
        description.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
