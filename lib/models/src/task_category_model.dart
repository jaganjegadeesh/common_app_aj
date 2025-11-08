// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class TaskCategoryModel {
  final String? uid;
  final String name;
  final String lowercaseName;
  final DateTime createdAt;
  final DateTime updatedAt;

  TaskCategoryModel({
    this.uid,
    required this.name,
    String? lowercaseName,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseName = lowercaseName ?? name.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  TaskCategoryModel copyWith({
    String? uid,
    String? name,
    String? lowercaseName,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TaskCategoryModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      lowercaseName: lowercaseName ?? this.lowercaseName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory TaskCategoryModel.fromMap(String uid, Map<String, dynamic> map) {
    return TaskCategoryModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  factory TaskCategoryModel.fromRefMap(String uid, Map<String, dynamic> map) {
    return TaskCategoryModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory TaskCategoryModel.fromJson(String uid, String source) =>
      TaskCategoryModel.fromMap(
          uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'TaskCategoryModel(uid: $uid, name: $name, lowercaseName: $lowercaseName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant TaskCategoryModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.lowercaseName == lowercaseName &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        name.hashCode ^
        lowercaseName.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
