import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/utils.dart';

class HeaderWidgetWithBack extends StatelessWidget {
  final String headerTitle;
  final void Function()? onPressed;
  const HeaderWidgetWithBack({
    super.key,
    required this.headerTitle,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildArrowBack(context: context, onPressed: onPressed),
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

  Container buildArrowBack({
    required BuildContext context,
    required void Function()? onPressed,
  }) {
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
        onPressed: onPressed,
        icon: Icon(Icons.arrow_back_ios_new, size: 20),
        color: Colors.grey,
      ),
    );
  }
}
