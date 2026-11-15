import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class CalenderSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 5,left: 5),
      margin: EdgeInsets.symmetric(horizontal: 0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorManager.card,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 3,
            children: [
              Row(children: [img(), Gap(5), melady()]),
              Spacer(),
              hegry(),
            ],
          ),
          Gap(10),
          // Divider(color: ColorManager.purple, endIndent: 35, indent: 35),
        ],
      ),
    );
  }

  Text hegry() {
    return Text(
      '- 19 ربيع الثاني، 1448 هـ',
      textDirection: TextDirection.rtl,
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Text melady() {
    return Text(
      'الجمعة، 2 أكتوبر 2026',
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  SvgPicture img() {
    return SvgPicture.asset(
      'assets/images/vec17.svg',
      height: 25,
      color: ColorManager.purple,
    );
  }
}
