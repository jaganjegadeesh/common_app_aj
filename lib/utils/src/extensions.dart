import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/theme/theme.dart';

extension StringExtensions on String {
  String get capitalizeFirst =>
      isEmpty ? this : this[0].toUpperCase() + substring(1).toLowerCase();
  String get replaceSlashes => replaceAll('/', '_');
  String get first => substring(0, 1);
}

extension DateExtensions on DateTime {
  String get chatFormat => DateFormat('MMM d, h:mm a').format(this);
  String get monthYearFormat => DateFormat('MMM yyyy').format(this);
  String get formatDate => DateFormat('dd-MM-yyyy').format(this);
  String get formatDateTime => DateFormat('dd-MM-yyyy hh:mm a').format(this);
  String get formatDateMonthTime =>
      DateFormat('dd MMM yy hh:mm a').format(this);
  String get formatTime => DateFormat('hh:mm a').format(this);
  String get formatDateMonth => DateFormat('dd MMM yyyy').format(this);
  String get showDate {
    final now = DateTime.now();
    if (day == now.day && month == now.month && year == now.year) {
      return "Today";
    } else if (day == now.subtract(const Duration(days: 1)).day &&
        month == now.month &&
        year == now.year) {
      return "Yesterday";
    }
    return DateFormat('dd-MMM-yyyy').format(this);
  }
}

extension ColorExtensions on String {
  Color get getColorForFile {
    switch (toLowerCase()) {
      case 'xls':
      case 'xlsx':
        return Colors.green;
      case 'pdf':
        return Colors.red;
      case 'doc':
      case 'docx':
        return AppColors.blue;
      case 'ppt':
      case 'pptx':
        return Colors.orange;
      default:
        return Colors.black;
    }
  }
}
