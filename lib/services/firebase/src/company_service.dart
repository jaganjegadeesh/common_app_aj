import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/constants/constants.dart';
import '/models/models.dart';

class CompanyService {
  static final FirebaseFirestore firebase = FirebaseFirestore.instance;

   static Future<String> createCompany({required CompanyModel company}) async {
    try {
      var companyDoc = await firebase
          .collection(Collections.company.name)
          .add(company.toMap());

      debugPrint('Company created with ID: ${companyDoc.id}');
      return companyDoc.id;
    } catch (e, st) {
      debugPrint("Error creating company: $e");
      debugPrint("Stack trace: $st");

      throw Exception('Failed to create company: $e');
    }
  }

  
}
