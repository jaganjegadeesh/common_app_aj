// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '/utils/utils.dart';
import '/services/services.dart';
import '/constants/constants.dart';
import '/models/models.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseConfig firebase = FirebaseConfig();
  static const String _updatePasswordUrl = AppStrings.updatePasswordUrl;
  static const String _deleteUserUrl = AppStrings.deleteUserUrl;

  static Future<User?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return result.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          throw 'The email address is not valid.';
        case 'user-disabled':
          throw 'This user account has been disabled. Please contact support.';
        case 'user-not-found':
          throw 'No user found with this email. Please check or sign up.';
        case 'wrong-password':
          throw 'Incorrect password. Please try again.';
        case 'network-request-failed':
          throw 'No internet connection. Please check your network.';
        case 'too-many-requests':
          throw 'Too many login attempts. Please try again later.';
        default:
          throw 'Sign-in failed: ${e.message}';
      }
    }
  }

  static Future<User?> signUpWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      User? user = result.user;
      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw 'The password is too weak.';
      } else if (e.code == 'email-already-in-use') {
        throw 'This email is already registered.';
      } else if (e.code == 'invalid-email') {
        throw 'The email address is not valid.';
      } else {
        throw 'Error: ${e.message}';
      }
    }
  }

  static Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw 'Error: ${e.message}';
    }
  }

  static Future<String> updateAuthPassword(
      String email, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse(_updatePasswordUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"email": email, "newPassword": newPassword}),
      );

      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        return data["message"];
      } else {
        return "${response.statusCode} ${data['error'] ?? ''}";
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw e.toString();
    }
  }

  static Future<String> deleteAuthUser(String email) async {
    try {
      final response = await http.post(
        Uri.parse(_deleteUserUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"email": email}),
      );
      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        return data["message"];
      } else {
        return "${response.statusCode} ${data['error'] ?? ''}";
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw e.toString();
    }
  }

  static Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw e.toString();
    }
  }

  static Future<Map<String, dynamic>> checkLogin(
      {required String email, required String password}) async {
    try {
      var companies = await firebase.users.get();
      if (companies.docs.isEmpty) {
        return {"status": false, "error": "Organization not found"};
      }
      for (var data in companies.docs) {
        var users = await firebase.users
            .doc(data.id)
            .collection(Collections.employees.name)
            .where('email', isEqualTo: email)
            .get();

        // Check if the user exists in the current company
        if (users.docs.isNotEmpty) {
          var uData = users.docs.first;
          var user = await firebase.users
              .doc(data.id)
              .collection(Collections.employees.name)
              .doc(uData.id)
              .get();

          // Check if the password matches
          if (user.exists) {
            await _trackDevice(cid: data.id, uid: user.id);
            return {
              "status": true,
              "collectionId": data.id,
              "uid": user.id,
              "userData": user.data()
            };
          } else {
            return {"status": false, "error": "No data found for user"};
          }
        }
      }
      return {"status": false, "error": "No user found"};
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw e.toString();
    }
  }

  static Future<void> _trackDevice(
      {required String cid, required String uid}) async {
    try {
      if (kIsWeb) {
        return;
      }
      var deviceInfo = await DeviceInfo.getDeviceInfo();

      var deviceMap = deviceInfo.toMap();

      var userDoc = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid)
          .get();

      if (!userDoc.exists) {
        return;
      }

      List<dynamic> devicesRaw = userDoc.data()?['devices'] ?? [];
      List<DeviceModel> devices = devicesRaw
          .map((e) => DeviceModel.fromMap(e as Map<String, dynamic>))
          .toList();

      bool deviceExists = devices.any((d) =>
          d.toMatchMap().toString() == deviceInfo.toMatchMap().toString());

      if (deviceExists) {
        // Update lastLoginAt for the existing device
        devices = devices.map((d) {
          if (d.toMatchMap().toString() == deviceInfo.toMatchMap().toString()) {
            var map = d.toMap();
            if (kIsMobile) {
              map['fcmId'] = deviceMap['fcmId'];
            }
            map['lastLoginAt'] = DateTime.now().millisecondsSinceEpoch;
            return DeviceModel.fromMap(map);
          }
          return d;
        }).toList();

        await firebase.users
            .doc(cid)
            .collection(Collections.employees.name)
            .doc(uid)
            .update({'devices': devices.map((d) => d.toMap()).toList()});
      } else {
        await firebase.users
            .doc(cid)
            .collection(Collections.employees.name)
            .doc(uid)
            .update({
          "devices": FieldValue.arrayUnion([deviceMap])
        });
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw e.toString();
    }
  }

  static Future<void> removeCurrentDeviceFcm() async {
    if (kIsWeb) return;

    var cid = await Spdb.getCid();
    var uid = await Spdb.getUid();

    try {
      var deviceInfo = await DeviceInfo.getDeviceInfo();
      var userRef = firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid);

      var userDoc = await userRef.get();
      if (!userDoc.exists) return;

      List<dynamic> devicesRaw = userDoc.data()?['devices'] ?? [];
      List<DeviceModel> devices = devicesRaw
          .map((e) => DeviceModel.fromMap(e as Map<String, dynamic>))
          .toList();

      devices = devices.map((d) {
        if (d.toMatchMap().toString() == deviceInfo.toMatchMap().toString()) {
          var map = d.toMap();
          map['fcmId'] = null;
          return DeviceModel.fromMap(map);
        }
        return d;
      }).toList();

      await userRef.update({
        'devices': devices.map((d) => d.toMap()).toList(),
      });
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      debugPrint('Error removing device FCM ID: $e');
      throw e.toString();
    }
  }

  static Future<bool> checkUserEmailExists(
      {required String email, String? uid}) async {
    try {
      Query<Map<String, dynamic>> query = firebase.users;

      if (uid != null) {
        query = query.where(FieldPath.documentId, isNotEqualTo: uid);
      }

      var companies = await query.get();

      for (var i in companies.docs) {
        if (i.exists) {
          var user = await firebase.users
              .doc(i.id)
              .collection(Collections.employees.name)
              .where('email', isEqualTo: email)
              .get();
          if (user.docs.isNotEmpty) {
            return true;
          }
        }
      }

      return false;
    } catch (e) {
      throw e.toString();
    }
  }
}
