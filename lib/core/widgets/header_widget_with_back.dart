import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/utils.dart';

class HeaderWidgetWithBack extends StatelessWidget {
  final String headerTitle;

  const HeaderWidgetWithBack({super.key, required this.headerTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildArrowBack(context),
        Expanded(
          child: Center(
            child: Text(
              headerTitle,
              style: GoogleFonts.tajawal(
                color: ColorManager.black,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        Gap(30),
      ],
    );
  }

  Container buildArrowBack(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        boxShadow: [Utils.arrowShadow],
        shape: BoxShape.circle,
        color: ColorManager.white,
      ),
      child: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back_ios_new, size: 20),
        color: Colors.grey,
      ),
    );
  }
}
