import 'package:flutter/material.dart';

import '/constants/constants.dart';
import '/models/models.dart';
import '/services/services.dart';

class DepartmentService {
  static final FirebaseConfig firebase = FirebaseConfig();

  static Future<void> createDepartment(
      {required DepartmentModel department}) async {
    try {
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.departments.name)
          .add(department.toMap());
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating department: $e';
    }
  }

  static Future<void> editDepartment(
      {required String uid, required DepartmentModel department}) async {
    try {
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.departments.name)
          .doc(uid)
          .update(department.toUpdateMap());
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating department: $e';
    }
  }

  static Future<DepartmentModel> getDepartment({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var departmentDoc = await firebase.users
          .doc(cid)
          .collection(Collections.departments.name)
          .doc(uid)
          .get();

      if (departmentDoc.exists) {
        var departmentData = departmentDoc.data();
        if (departmentData != null) {
          var department =
              DepartmentModel.fromMap(departmentDoc.id, departmentData);
          return department;
        } else {
          throw 'Department data is empty';
        }
      } else {
        throw 'Department not found';
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating department: $e';
    }
  }

  static Future<List<DepartmentModel>> getAllDepartments() async {
    try {
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.departments.name)
          .get();

      List<DepartmentModel> departments = querySnapshot.docs.map((doc) {
        return DepartmentModel.fromMap(doc.id, doc.data());
      }).toList();

      return departments;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error fetching departments: $e';
    }
  }

  static Future<void> deleteDepartment({required String uid}) async {
    try {
      var cid = await Spdb.getCid();

      var subDepartmentAssignedDocs = await firebase.users
          .doc(cid)
          .collection(Collections.subDepartments.name)
          .where('departmentUid', isEqualTo: uid)
          .get();

      if (subDepartmentAssignedDocs.docs.isNotEmpty) {
        throw 'This department is assigned to a sub department. Please delete the sub department first.';
      }
      var employeeAssignedDocs = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .where('department.uid', isEqualTo: uid)
          .get();

      if (employeeAssignedDocs.docs.isNotEmpty) {
        throw 'This department is assigned to a employee. Please delete the employee first.';
      }

      return firebase.users
          .doc(cid)
          .collection(Collections.departments.name)
          .doc(uid)
          .delete();
    } catch (e) {
      throw e.toString();
    }
  }
}
