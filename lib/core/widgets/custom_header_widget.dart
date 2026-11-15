import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class CustomHeaderWidget extends StatelessWidget {
  final String headerTitle;
  const CustomHeaderWidget({super.key, required this.headerTitle});

  @override
  Widget build(BuildContext context) {
    return Text(
      headerTitle,
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
