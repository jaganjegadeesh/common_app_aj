import 'package:flutter/material.dart';

import '/constants/constants.dart';
import '/models/models.dart';
import '/services/services.dart';

class DesignationService {
  static final FirebaseConfig firebase = FirebaseConfig();

  static Future<void> createDesignation(
      {required DesignationModel designation}) async {
    try {
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.designations.name)
          .add(designation.toMap());
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating designation: $e';
    }
  }

  static Future<void> editDesignation(
      {required String uid, required DesignationModel designation}) async {
    try {
      var cid = await Spdb.getCid();
      await firebase.users
          .doc(cid)
          .collection(Collections.designations.name)
          .doc(uid)
          .update(designation.toUpdateMap());
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating designation: $e';
    }
  }

  static Future<DesignationModel> getDesignation({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var designationDoc = await firebase.users
          .doc(cid)
          .collection(Collections.designations.name)
          .doc(uid)
          .get();

      if (designationDoc.exists) {
        var designationData = designationDoc.data();
        if (designationData != null) {
          var designation =
              DesignationModel.fromMap(designationDoc.id, designationData);
          return designation;
        } else {
          throw 'Designation data is empty';
        }
      } else {
        throw 'Designation not found';
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating designation: $e';
    }
  }

  static Future<List<DesignationModel>> getAllDesignations() async {
    try {
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.designations.name)
          .get();

      List<DesignationModel> designations = querySnapshot.docs.map((doc) {
        return DesignationModel.fromMap(doc.id, doc.data());
      }).toList();

      return designations;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error fetching designations: $e';
    }
  }

  static Future<void> deleteDesignation({required String uid}) async {
    try {
      var cid = await Spdb.getCid();

      var employeeAssignedDocs = await firebase.users
          .doc(cid)
          .collection(Collections.employees.name)
          .where('designation.uid', isEqualTo: uid)
          .get();

      if (employeeAssignedDocs.docs.isNotEmpty) {
        throw 'This designation is assigned to a employee. Please delete the employee first.';
      }

      return firebase.users
          .doc(cid)
          .collection(Collections.designations.name)
          .doc(uid)
          .delete();
    } catch (e) {
      throw e.toString();
    }
  }
}
