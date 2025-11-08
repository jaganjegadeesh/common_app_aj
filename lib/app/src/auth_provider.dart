import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/services/services.dart';
import '/views/views.dart';
import '/constants/constants.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  Widget? _homeWidget;
  FirebaseFirestore firebase = FirebaseFirestore.instance;

  bool get isLoggedIn => _isLoggedIn;
  Widget? get homeWidget => _homeWidget;

  Future<void> checkLoginStatus() async {
    var isLogin = await Spdb.checkLogin();
     var company = await firebase
          .collection(Collections.company.name)
          .get();
      var admin = await EmployeeService.getAllEmployees();

    // var vs = await Versions.checkVersion();

    // if (vs["status"]) {
    if(company.docs.isNotEmpty) {
      if(admin.isNotEmpty) {
        if (isLogin) {
          _homeWidget = const MainScreen();
        } else {
          _homeWidget = const Login();
        }
      } else {
        _homeWidget = const Register(); 
      }
    } else {
        _homeWidget = const CompanyRegister();
    }
    // } else {
    //   _homeWidget = Update(uD: vs["vd"]);
    // }

    _isLoggedIn = true;
    notifyListeners();
  }
}
