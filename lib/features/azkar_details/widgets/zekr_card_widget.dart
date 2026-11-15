import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/features/azkar_details/widgets/DhikrCounterButton.dart';
import 'package:test/core/color_manager.dart';

class ZekrCardWidget extends StatelessWidget {
  final String zekrContent;
  final int count;
  const ZekrCardWidget({
    super.key,
    required this.zekrContent,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        padding: EdgeInsets.only(top: 15),
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.all(Radius.circular(15)),
          border: Border.all(color: ColorManager.card, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE8DFD7),
              blurRadius: 15,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 12, left: 12, bottom: 15),
              child: Text(
                zekrContent,
                textAlign: TextAlign.justify,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.tajawal(
                  height: 1.8,
                  color: ColorManager.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            DhikrCounterButton(count: count),
          ],
        ),
      ),
    );
  }
}
