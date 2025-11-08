import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import '/theme/theme.dart';

class FlushBar {
  static void show(BuildContext context, String message,
      {bool isSuccess = true}) {
    Flushbar(
      message: message,
      icon: Icon(
        isSuccess ? Icons.check_circle : Icons.error,
        color: AppColors.white,
      ),
      duration: const Duration(seconds: 5),
      backgroundColor: isSuccess ? Colors.green.shade600 : Colors.red.shade600,
      margin: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(10),
      flushbarPosition: FlushbarPosition.BOTTOM,
    ).show(context);
  }
}
