import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qcf_quran/qcf_quran.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/features/mushaf/pageview_quran_screen.dart';

class SuraCardWidget extends StatelessWidget {
  final int suraNumber;
  const SuraCardWidget({super.key, required this.suraNumber});

  @override
  Widget build(BuildContext context) {
    String placeAr(int suraNumber) {
      final p = getPlaceOfRevelation(suraNumber).toString().toLowerCase();

      if (p.contains('مك')) return 'مكية';
      if (p.contains('مد')) return 'مدنية';

      if (p.contains('mak') || p.contains('mec')) return 'مكية';
      if (p.contains('mad') || p.contains('med')) return 'مدنية';

      return p;
    }

    final page = getPageNumber(suraNumber, 1);
    final name = getSurahNameArabic(suraNumber);
    final place = placeAr(suraNumber);
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PageviewQuranScreen(initialPage: page),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        margin: const EdgeInsets.symmetric(horizontal: 10),
        height: 65,
        decoration: BoxDecoration(
          color: ColorManager.card,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          spacing: 8,
          children: [
            buildSuraNumber(),
            buildSuraName(name),
            const Spacer(),
            buildPlace(place),
          ],
        ),
      ),
    );
  }

  Text buildPlace(String place) {
    return Text(
      place,
      style: GoogleFonts.amiriQuran(
        color: ColorManager.purple,
        fontSize: 22,
        height: 1.2,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Text buildSuraName(String name) {
    return Text(
      name,
      style: GoogleFonts.amiriQuran(
        color: ColorManager.purple,
        fontSize: 22,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Stack buildSuraNumber() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          '$suraNumber',
          style: TextStyle(
            color: ColorManager.purple,
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
        SvgPicture.asset(
          'assets/images/vec23.svg',
          height: 38,
          colorFilter: ColorFilter.mode(ColorManager.purple, BlendMode.srcIn),
        ),
      ],
    );
  }
}
