import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/constants/constants.dart';
import '/models/models.dart';
import '/services/services.dart';

class EmployeeService {
  static final FirebaseConfig firebase = FirebaseConfig();
  static final _col = FirebaseFirestore.instance.collection('employees');

  static Future<bool> employeeIdExists({required String employeeId}) async {
    final id = employeeId.trim().toLowerCase();
    final snap = await _col.doc(id).get();
    return snap.exists;
  }

  static Future<bool> checkEmployeeIdExists(
      {required String employeeId}) async {
    try {
      var lowerCaseEmployeeId = employeeId.toLowerCase();
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .where('lowerCaseEmployeeId', isEqualTo: lowerCaseEmployeeId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating employee: $e';
    }
  }

  static Future<void> createEmployee({required EmployeeModel employee}) async {
    try {
      await AuthService.signUpWithEmailAndPassword(
          employee.email, employee.password);
      var cid = await Spdb.getCid();
      var employeeDoc = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .add(employee.toMap());
      await _createChat(uid: employeeDoc.id);
      // await CacheService.syncAllCollections();
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating employee: $e';
    }
  }

   static Future<void> registerEmployee({required EmployeeModel employee}) async {
    final id = employee.lowercaseEmployeeId;
    await FirebaseFirestore.instance.runTransaction((tx) async {
      final ref = _col.doc(id);
      final cur = await tx.get(ref);
      if (cur.exists) {
        throw 'Employee ID already exists';
      }
      tx.set(ref, employee.toMap());
    });
  }

  static Future<void> editEmployee(
      {required String uid, required EmployeeModel employee}) async {
    try {
      // await AuthService.signUpWithEmailAndPassword(
      //     employee.email, employee.password);
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid)
          .update(employee.toUpdateMap());
      await _createChat(uid: uid);
      // await CacheService.syncAllCollections();
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating employee: $e';
    }
  }

  static Future<EmployeeModel> getEmployee({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var employeeDoc = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid)
          .get();

      if (employeeDoc.exists) {
        var employeeData = employeeDoc.data();
        if (employeeData != null) {
          var employee = EmployeeModel.fromMap(employeeDoc.id, employeeData);
          return employee;
        } else {
          throw 'Employee data is empty';
        }
      } else {
        throw 'Employee not found';
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating employee: $e';
    }
  }

  static Future<List<EmployeeModel>> getAllEmployees() async {
    try {
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .get();

      List<EmployeeModel> employees = querySnapshot.docs.map((doc) {
        return EmployeeModel.fromMap(doc.id, doc.data());
      }).toList();

      return employees;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error fetching employees: $e';
    }
  }

  static Future<void> deleteEmployeeImage({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var employee = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid)
          .get();
      var profileImageUrl = employee.data()?['profileImageUrl'];
      if (profileImageUrl != null) {
        await StorageService.deleteImage(profileImageUrl);
      }

      await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .doc(uid)
          .update({'profileImageUrl': null});
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error deleting employee: $e';
    }
  }

  static Future<void> _createChat({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      // Fetch all employees (except current user)
      var allEmployees = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .where(FieldPath.documentId, isNotEqualTo: uid)
          .get();

      if (allEmployees.docs.isEmpty) return;

      for (var empDoc in allEmployees.docs) {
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
