import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/constants/constants.dart';
import '/models/models.dart';
import '/services/services.dart';

class AdminService {
  static final FirebaseConfig firebase = FirebaseConfig();

  static Future<bool> checkAdminIdExists(
      {required String adminId}) async {
    try {
      var lowerCaseAdminId = adminId.toLowerCase();
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .where('lowerCaseAdminId', isEqualTo: lowerCaseAdminId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating Admin: $e';
    }
  }

  static Future<void> createAdmin({required AdminModel admin}) async {
    try {
      await AuthService.signUpWithEmailAndPassword(
          admin.email, admin.password);
      var cid = await Spdb.getCid();
      
      var adminDoc = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .add(admin.toMap());
      await _createChat(uid: adminDoc.id);
      // await CacheService.syncAllCollections();
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating admin: $e';
    }
  }

  static Future<void> editAdmin(
      {required String uid, required AdminModel admin}) async {
    try {
      // await AuthService.signUpWithEmailAndPassword(
      //     admin.email, admin.password);
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .doc(uid)
          .update(admin.toUpdateMap());
      await _createChat(uid: uid);
      // await CacheService.syncAllCollections();
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating Admin: $e';
    }
  }

  static Future<AdminModel> getAdmin({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var adminDoc = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .doc(uid)
          .get();

      if (adminDoc.exists) {
        var adminData = adminDoc.data();
        if (adminData != null) {
          var admin = AdminModel.fromMap(adminDoc.id, adminData);
          return admin;
        } else {
          throw 'admin data is empty';
        }
      } else {
        throw 'admin not found';
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating admin: $e';
    }
  }

  static Future<List<AdminModel>> getAllAdmins() async {
    try {
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .get();

      List<AdminModel> admins = querySnapshot.docs.map((doc) {
        return AdminModel.fromMap(doc.id, doc.data());
      }).toList();

      return admins;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error fetching Admins: $e';
    }
  }

  static Future<void> deleteAdminImage({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var admin = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .doc(uid)
          .get();
      var profileImageUrl = admin.data()?['profileImageUrl'];
      if (profileImageUrl != null) {
        await StorageService.deleteImage(profileImageUrl);
      }

      await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .doc(uid)
          .update({'profileImageUrl': null});
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error deleting admin: $e';
    }
  }

  static Future<void> _createChat({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      // Fetch all admins (except current user)
      var allAdmins = await firebase.users
          .doc(cid)
          .collection(Collections.admin.name)
          .where(FieldPath.documentId, isNotEqualTo: uid)
          .get();

      if (allAdmins.docs.isEmpty) return;

      for (var empDoc in allAdmins.docs) {
        var empId = empDoc.id;

        var existingChats = await firebase.users
            .doc(cid)
            .collection(Collections.chats.name)
            .where('participants', arrayContains: empId)
            .get();

        bool chatExists = existingChats.docs.any((doc) {
          List participants = doc.data()['participants'];
          return participants.contains(uid) && participants.contains(empId);
        });

        if (!chatExists) {
          ChatModel chatModel = ChatModel(
            createdBy: uid,
            participants: [uid, empId],
            createdAt: DateTime.now(),
            lastMessage: LastMessageModel(
              message: 'Hey!. I have joined the team.',
              senderId: uid,
            ),
          );

          await firebase.users.doc(cid).collection(Collections.chats.name).add(
                chatModel.toMap(),
              );
        }
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Failed to create chat: $e';
    }
  }
}
