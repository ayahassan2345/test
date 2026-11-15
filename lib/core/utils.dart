import 'package:flutter/material.dart';
import 'package:test/core/color_manager.dart';

class Utils {
  static BoxShadow buttonBoxShadow = BoxShadow(
    color: const Color.fromARGB(255, 135, 116, 84),
    blurRadius: 15,
    spreadRadius: 0,
  );
  static BoxShadow cardBoxShadow = BoxShadow(
    color: ColorManager.cardBorder,
    blurRadius: 14,
    spreadRadius: 2,
    offset: const Offset(0, 2),
  );
  static BoxShadow arrowShadow = BoxShadow(
    color: Color(0x26000000),
    blurRadius: 8,
    spreadRadius: 1,
    offset: const Offset(0, 3),
  );

  
}
