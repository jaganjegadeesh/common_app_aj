// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class DealStatusModel {
  String? uid;
  final String name;
  final String lowercaseName;
  final String description;
  final int color;
  final int orderNumber;
  final bool isMoveToDeal;
  final DateTime createdAt;
  final DateTime updatedAt;
  DealStatusModel({
    this.uid,
    required this.name,
    required this.description,
    required this.color,
    required this.orderNumber,
    this.isMoveToDeal = false,
    String? lowercaseName,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : lowercaseName = lowercaseName ?? name.toLowerCase(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  DealStatusModel copyWith({
    String? uid,
    String? name,
    String? lowercaseName,
    String? description,
    int? color,
    int? orderNumber,
    bool? isMoveToDeal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DealStatusModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      lowercaseName: lowercaseName ?? this.lowercaseName,
      description: description ?? this.description,
      color: color ?? this.color,
      orderNumber: orderNumber ?? this.orderNumber,
      isMoveToDeal: isMoveToDeal ?? this.isMoveToDeal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'color': color,
      'orderNumber': orderNumber,
      'isMoveToDeal': isMoveToDeal,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'name': name,
      'lowercaseName': lowercaseName,
      'description': description,
      'color': color,
      'isMoveToDeal': isMoveToDeal,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory DealStatusModel.fromMap(String uid, Map<String, dynamic> map) {
    return DealStatusModel(
      uid: uid,
      name: map['name'] as String,
      lowercaseName: map['lowercaseName'] as String,
      description: map['description'] as String,
      color: map['color'] as int,
      orderNumber: map['orderNumber'] as int,
      isMoveToDeal: (map['isMoveToDeal'] ?? false) as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory DealStatusModel.fromJson(String uid, String source) =>
      DealStatusModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'DealStatusModel(uid: $uid, name: $name, lowercaseName: $lowercaseName, description: $description, color: $color, isMoveToDeal: $isMoveToDeal, orderNumber: $orderNumber, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant DealStatusModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.lowercaseName == lowercaseName &&
        other.description == description &&
        other.color == color &&
        other.orderNumber == orderNumber &&
        other.isMoveToDeal == isMoveToDeal &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        name.hashCode ^
        lowercaseName.hashCode ^
        description.hashCode ^
        color.hashCode ^
        orderNumber.hashCode ^
        isMoveToDeal.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
