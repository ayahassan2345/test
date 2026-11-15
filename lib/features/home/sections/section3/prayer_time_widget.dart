import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class PrayerTimeWidget extends StatefulWidget {
  final String imgPath;
  final String name;
  final String time;
  final double size;
  const PrayerTimeWidget({
    super.key,
    required this.imgPath,
    required this.name,
    required this.time,
    required this.size,
  });

  @override
  State<PrayerTimeWidget> createState() => _PrayerTimeWidgetState();
}

class _PrayerTimeWidgetState extends State<PrayerTimeWidget> {
  bool isCurrentPray = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        isCurrentPray = true;
        setState(() {});
      },
      child: Container(
        height: 94,
        width: 58,
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: ColorManager.card, width: 2),
          color: ColorManager.purple,
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              widget.imgPath,
              height: 35,
                color:  ColorManager.pink,
            ),
            Gap(2),
            Text(
              widget.name,
              style: GoogleFonts.tajawal(
                color:  ColorManager.pink,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(4),
            Text(
              widget.time,
              style: GoogleFonts.tajawal(
                color:  ColorManager.pink,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
