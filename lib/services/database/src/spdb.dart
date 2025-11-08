import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '/views/views.dart';
import '/models/models.dart';

class Spdb {
  // Db._internal();

  // static final Db _instance = Db._internal();

  // factory Db() {
  //   return _instance;
  // }

  static Future<SharedPreferences> _connect() async {
    return await SharedPreferences.getInstance();
  }

  static Future<bool> checkLogin() async {
    var cn = await _connect();
    bool? r = cn.getBool('login');
    return r ?? false;
  }

  static Future<void> setLogin(
      {required EmployeeModel model, required String cid}) async {
    var cn = await _connect();
    var employee = model.toMap();
    employee['uid'] = model.uid;
    cn.setString('user', json.encode(employee));
    cn.setString('cid', cid);
    cn.setBool('login', true);
  }

  static Future<void> setCid( {required String cid}) async {
    var cn = await _connect();
    cn.setString('cid', cid);
  }

  static Future<EmployeeModel?> getUser() async {
    try {
      var cn = await _connect();
      if (cn.getString('user') != null) {
        Map<String, dynamic> data = json.decode(cn.getString('user')!);
        return EmployeeModel.fromMap(data['uid'], data);
      } else {
        await forceLogout();
      }
      return null;
    } catch (e) {
      await forceLogout();
    }
    return null;
  }

  static Future<String?> getCid() async {
    var cn = await _connect();
    return cn.getString('cid');
  }



  static Future<String?> getUid() async {
    var cn = await _connect();
    if (cn.getString('user') != null) {
      Map<String, dynamic> data = json.decode(cn.getString('user')!);
      return data['uid'];
    }
    return null;
  }

  static Future<bool> clearDb() async {
    var cn = await _connect();
    return cn.clear();
  }
}
