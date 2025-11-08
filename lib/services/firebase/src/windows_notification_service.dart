import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:local_notifier/local_notifier.dart';
import 'package:window_manager/window_manager.dart';
import '/services/services.dart';
import '/app/app.dart';
import '/constants/constants.dart';
import '/views/views.dart';

class FirestoreNotificationListener {
  static final FirebaseConfig firebase = FirebaseConfig();
  static String? lastNotificationId;

  static void listenForNotifications() async {
    var cid = await Spdb.getCid();
    var uid = await Spdb.getUid();

    if (uid != null && cid != null) {
      firebase.users
          .doc(cid)
          .collection(Collections.notifications.name)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .listen(
        (querySnapshot) {
          for (var change in querySnapshot.docChanges) {
            if (change.type == DocumentChangeType.added) {
              var data = change.doc.data();

              DateTime createdAt =
                  DateTime.fromMillisecondsSinceEpoch(data?['createdAt']);

              if (DateTime.now().difference(createdAt).inSeconds < 30) {
                String docId = change.doc.id; // Unique ID of the document

                // Skip past notifications
                if (lastNotificationId != null && docId == lastNotificationId) {
                  continue;
                }

                lastNotificationId = docId; // Update last seen notification

                String title = data?['title'] ?? 'New Notification';
                String message = data?['message'] ?? 'You have a new message';

                List<String> toUids = data?['toUids'] != null
                    ? (data?['toUids'] as List)
                        .map((e) => e.toString().trim())
                        .toList()
                    : [];

                Map<String, dynamic> payload =
                    data?['payload'] != null ? data!['payload'] : {};

                if (toUids.contains(uid.trim())) {
                  LocalNotification notification = LocalNotification(
                    title: title,
                    body: message,
                  );

                  notification.onClick = () async {
                    await windowManager.focus();
                    await windowManager.show();

                    var navigator = navigatorKey.currentState;
                    if (navigator == null) return;
                    navigator.pushAndRemoveUntil(
                      CupertinoPageRoute(builder: (_) => const MainScreen()),
                      (route) => false,
                    );
                    if (payload.containsKey('type')) {
                      // payload['type'] = payload['type'].toString().trim();
                      // if (payload['type'] == 'task') {
                      //   navigator.push(
                      //     CupertinoPageRoute(
                      //       builder: (context) =>
                      //           TaskView(uid: payload['taskId']),
                      //     ),
                      //   );
                      // }
                    }
                  };

                  notification.show();
                }
              }
            }
          }
        },
      );
    }
  }
}
