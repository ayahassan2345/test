import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class Setting extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            SafeArea(
              child: Center(
                child: Text(
                  'الاعدادات',
                  style: GoogleFonts.tajawal(
                    color: ColorManager.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Gap(20),
            Column(
              spacing: 8,
              children: [
                settingCard(context, Icons.notifications, 'الاشعارات'),
                settingCard(context, Icons.dark_mode, 'السمة'),
                settingCard(context, Icons.language, 'اللغة'),
                settingCard(context, Icons.info, 'عن البرنامج'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  InkWell settingCard(BuildContext context, IconData icon, String title) {
    return InkWell(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) {
        //       return QuranPlayerDetails();
        //     },
        //   ),
        // );
      },
      child: Container(
        height: 65,
        padding: EdgeInsets.symmetric(horizontal: 8),
        margin: EdgeInsets.symmetric(horizontal: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: ColorManager.card),
        ),
        child: Row(
          spacing: 8,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.card,
                ),
                child: Icon(icon, color: ColorManager.purple),
              ),
            ),
            Text(
              title,
              textDirection: TextDirection.rtl,
              style: GoogleFonts.tajawal(
                color: ColorManager.black,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: ColorManager.text,
            ),
          ],
        ),
      ),
    );
  }
}
