import 'package:flutter/material.dart';
import 'package:path/path.dart';

class AppColors {
  static const Color primary = Color(0xFF1565C0);
  static const Color secondary = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F5F5);
  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.black54;
  static const Color error = Colors.red;
}


class UtiliyWidget{

  static Widget verticalSpace(double height) {
    return SizedBox(height: height);
  }


  static Widget horizontalSpace(double width) {
    return SizedBox(width: width);
  }

  static void goBack(BuildContext context) {
    Navigator.pop(context);
  }
}