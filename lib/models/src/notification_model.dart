class NotificationModel {
  String? uid;
  String title;
  String message;
  List<String> toFcms;
  List<String> toUids;
  Map<String, dynamic> payload;
  DateTime? createdAt;
  NotificationModel({
    this.uid,
    required this.title,
    required this.message,
    required this.toFcms,
    required this.toUids,
    required this.payload,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'message': message,
      'toFcms': toFcms,
      'toUids': toUids,
      'payload': payload,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    };
  }

  factory NotificationModel.fromMap(String uid, Map<String, dynamic> map) {
    return NotificationModel(
      uid: uid,
      title: map['title'] as String,
      message: map['message'] as String,
      toFcms: (map['toFcms'] as List).map((e) => e.toString()).toList(),
      toUids: (map['toUids'] as List).map((e) => e.toString()).toList(),
      payload: map['payload'] as Map<String, dynamic>,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'])
          : null,
    );
  }
}
