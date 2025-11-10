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

    var admin = await CompanyService.GetPrimaryAdmin();
  
    // var vs = await Versions.checkVersion();

    // if (vs["status"]) {
    if(admin) {
      if (isLogin) {
        _homeWidget = const MainScreen();
      } else {
        _homeWidget = const Login();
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
