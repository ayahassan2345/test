import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
// import 'quran_player_details.dart';

class QuranPlayerScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Gap(50),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(right: 8),
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorManager.border),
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
                ),
                Spacer(),
                Center(
                  child: Text(
                    'القران الكريم',
                    style: GoogleFonts.tajawal(
                      color: ColorManager.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Gap(35),
                Spacer(),
              ],
            ),
            Gap(20),
            quranPlayerCard(context),
            Gap(10),
            quranPlayerCard(context),
            Gap(10),
            quranPlayerCard(context),
            Gap(10),
            quranPlayerCard(context),
            Gap(10),
          ],
        ),
      ),
    );
  }

  Widget quranPlayerCard(BuildContext context) {
    return InkWell(
      onTap: () {
     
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
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/vec10.svg',
                    height: 30,
                  ),
                ),
              ),
            ),
            Text(
              ' ابو بكر الشاطري - حفص',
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
