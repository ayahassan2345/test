import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/utils.dart';
import 'package:test/features/home/sections/section1/calender_section.dart';
import 'package:test/features/home/sections/section3/prayer_time_section.dart';

class NextPraySection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.only(top: 10, bottom: 0, left: 5),
      decoration: BoxDecoration(
        color: ColorManager.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorManager.card, width: 1.5),
        boxShadow: [Utils.buttonBoxShadow],
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          children: [
            // Gap(10),
            // Gap(15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 3,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [nextPray(), nextPrayName(), loc()],
                ),
                counter(),
              ],
            ),

            Gap(15),
            PrayerTimeSection(),

            Gap(20),
            CalenderSection(),
          ],
        ),
      ),
    );
  }

  Row loc() {
    return Row(
      spacing: 2,
      children: [
        Icon(Icons.location_on, size: 25, color: ColorManager.purple),
        Text(
          'محافظة القاهرة',
          style: GoogleFonts.tajawal(
            color: ColorManager.black,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Row nextPrayName() {
    return Row(
      children: [
        Text(
          'الفجر',
          style: GoogleFonts.tajawal(
            color: ColorManager.purple,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          ' - 12:56 مساءً  ',
          style: GoogleFonts.tajawal(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Text nextPray() {
    return Text(
      'الصلاة القادمة',
      style: GoogleFonts.tajawal(
        color: ColorManager.purple,
        fontSize: 25,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Container counter() {
    return Container(
      // height: 120,
      // width: 120,
      // padding: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.only(bottom: 0, left: 15, right: 15, top: 10),
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorManager.purple, width: 5),
      ),
      child: Column(
        children: [
          // Expanded(
          //   child: SvgPicture.asset(
          //     'assets/images/vec27.svg',
          //     height: 40,
          //     color: ColorManager.purple,
          //   ),
          // ),
          Text(
            'متبقي للأذان',
            style: GoogleFonts.tajawal(
              color: ColorManager.black,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          Gap(3),
          Text(
            '01:24:33',
            style: GoogleFonts.tajawal(
              color: ColorManager.black,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
