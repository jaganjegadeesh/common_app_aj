import 'package:flutter/material.dart';
import '/app/app.dart';
import '/services/services.dart';
import '/views/views.dart';

Future<void> forceLogout() async {
  try {
    await AuthService.removeCurrentDeviceFcm();
    Spdb.clearDb();

    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const Login()),
      (route) => false,
    );
  } catch (e) {
    debugPrint('Logout failed: $e');
  }
}

Future<void> logout(context) async {
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => const ConfirmDialog(
      title: "Logout",
      content: "Are you sure want to logout?",
    ),
  ).then((value) async {
    if (value != null && value) {
      futureLoading(context);
      await AuthService.removeCurrentDeviceFcm();
      Spdb.clearDb();
      Navigator.pop(context);
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const Login()));
      Snackbar.showSnackBar(
        context,
        content: "Logout Successfully",
        isSuccess: true,
      );
    }
  });
}
