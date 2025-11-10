// ignore_for_file: non_constant_identifier_names

import 'package:common_app/services/services.dart';
import 'package:flutter/material.dart';
import '/models/models.dart';

class CompanyService {
  static final FirebaseConfig firebase = FirebaseConfig();

   static Future<bool> GetPrimaryAdmin() async {
    try {
      var cid = "Common_app";
      var adminDoc = await firebase.users
          .doc(cid)
          .get();
      print(adminDoc.data());
      if (adminDoc.exists) {
        return true;
      }
      return false;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating admin: $e';
    }
  }

  static Future<String> createCompany({required CompanyModel company}) async {
    try {
      var cid = "Common_app";
      var companyDoc = await firebase.users
          .doc(cid)
          .set(company.toMap());

      debugPrint('Company created with ID: ${cid}');
      print(cid+"----");
      return cid;
    } catch (e, st) {
      debugPrint("Error creating company: $e");
      debugPrint("Stack trace: $st");

      throw Exception('Failed to create company: $e');
    }
  
}

  
}
