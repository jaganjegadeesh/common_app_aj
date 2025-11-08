// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '/models/models.dart';

class ChatModel {
  String? uid;
  String createdBy;
  List<String> participants;
  String? title;
  String? description;
  bool isGroupChat;
  LastMessageModel? lastMessage;
  DateTime? createdAt;
  DateTime? updatedAt;
  ChatModel({
    this.uid,
    required this.createdBy,
    required this.participants,
    this.title,
    this.description,
    this.isGroupChat = false,
    this.lastMessage,
    this.createdAt,
    this.updatedAt,
  });

  ChatModel copyWith({
    String? uid,
    String? createdBy,
    List<String>? participants,
    String? title,
    String? description,
    bool? isGroupChat,
    LastMessageModel? lastMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ChatModel(
      uid: uid ?? this.uid,
      createdBy: createdBy ?? this.createdBy,
      participants: participants ?? this.participants,
      title: title ?? this.title,
      description: description ?? this.description,
      isGroupChat: isGroupChat ?? this.isGroupChat,
      lastMessage: lastMessage ?? this.lastMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': createdBy,
      'participants': participants,
      'title': title,
      'description': description,
      'isGroupChat': isGroupChat,
      'lastMessage': lastMessage?.toMap(),
      'createdAt': createdAt?.millisecondsSinceEpoch,
      'updatedAt': updatedAt?.millisecondsSinceEpoch,
    };
  }

  factory ChatModel.fromMap(String uid, Map<String, dynamic> map) {
    return ChatModel(
      uid: uid,
      createdBy: map['createdBy'] as String,
      participants:
          (map['participants'] as List).map((e) => e.toString()).toList(),
      title: map['title'] != null ? map['title'] as String : null,
      description:
          map['description'] != null ? map['description'] as String : null,
      isGroupChat: map['isGroupChat'] as bool,
      lastMessage: map['lastMessage'] != null
          ? LastMessageModel.fromMap(map['lastMessage'] as Map<String, dynamic>)
          : null,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChatModel.fromJson(String uid, String source) =>
      ChatModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChatModel(uid: $uid, createdBy: $createdBy, participants: $participants, title: $title, description: $description, isGroupChat: $isGroupChat, lastMessage: $lastMessage, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant ChatModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.createdBy == createdBy &&
        listEquals(other.participants, participants) &&
        other.title == title &&
        other.description == description &&
        other.isGroupChat == isGroupChat &&
        other.lastMessage == lastMessage &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        createdBy.hashCode ^
        participants.hashCode ^
        title.hashCode ^
        description.hashCode ^
        isGroupChat.hashCode ^
        lastMessage.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}

class MessagesModel {
  String? uid;
  String senderId;
  List<String> receiverId;
  String message;
  bool approved;
  List<FileModel> attachments;
  bool edited;
  List<MessagesEditHistory> editHistory;
  String? replyFor;
  List<String> seenBy;
  DateTime? timestamp;
  MessagesModel({
    this.uid,
    required this.senderId,
    required this.receiverId,
    required this.message,
    this.approved = true,
    this.edited = false,
    this.replyFor,
    this.editHistory = const [],
    this.seenBy = const [],
    required this.attachments,
    this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'approved': approved,
      'seenBy': seenBy,
      'edited': edited,
      'editHistory': [],
      'replyFor': replyFor,
      'attachments': attachments.map((x) => x.toMap()).toList(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toEditMap() {
    return <String, dynamic>{
      'message': message,
      'edited': edited,
      'editHistory':
          FieldValue.arrayUnion([...editHistory.map((x) => x.toMap())]),
      'attachments':
          FieldValue.arrayUnion([...attachments.map((x) => x.toMap())]),
    };
  }

  factory MessagesModel.fromMap(Map<String, dynamic> map) {
    return MessagesModel(
      uid: map['uid'],
      senderId: map['senderId'] as String,
      receiverId: (map['receiverId'] as List).map((e) => e.toString()).toList(),
      message: map['message'] as String,
      approved: map['approved'] as bool,
      attachments: (map['attachments'] as List)
          .map<FileModel>(
            (x) => FileModel.fromMap(x as Map<String, dynamic>),
          )
          .toList(),
      seenBy: (map['seenBy'] as List).map((e) => e.toString()).toList(),
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int)
          : null,
      replyFor: map['replyFor'],
      edited: map['edited'] ?? false,
    );
  }
}

class LastMessageModel {
  String senderId;
  String message;
  DateTime? timestamp;
  LastMessageModel({
    required this.senderId,
    required this.message,
    this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'senderId': senderId,
      'message': message,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
  }

  factory LastMessageModel.fromMap(Map<String, dynamic> map) {
    return LastMessageModel(
      senderId: map['senderId'] as String,
      message: map['message'] as String,
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int)
          : null,
    );
  }

  factory LastMessageModel.empty() {
    return LastMessageModel(
      senderId: '',
      message: '',
    );
  }
}

class MessagesEditHistory {
  String message;
  DateTime? timestamp;
  MessagesEditHistory({
    required this.message,
    this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
  }

  factory MessagesEditHistory.fromMap(Map<String, dynamic> map) {
    return MessagesEditHistory(
      message: map['message'] as String,
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int),
    );
  }
}
