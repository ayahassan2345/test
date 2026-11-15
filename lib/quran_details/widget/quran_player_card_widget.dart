import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class QuranPlayerCardWidget extends StatelessWidget {
  final String suraNumber;
  final String suraName;
  final bool isPlaying;
  final VoidCallback? onTap;

  const QuranPlayerCardWidget({
    super.key,
    required this.suraNumber,
    required this.suraName,
    required this.isPlaying,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 65,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: ColorManager.card),
          boxShadow: const [
            BoxShadow(color: Color(0xFFE8DFD7), blurRadius: 15),
          ],
        ),
        child: Row(
          spacing: 8,
          children: [
            buildNum(suraNumber: suraNumber),
            buildTitle(suraName: suraName),
          ],
        ),
      ),
    );
  }
}

Container buildNum({required String suraNumber}) {
  return Container(
    height: 40,
    width: 40,
    decoration: BoxDecoration(shape: BoxShape.circle, color: ColorManager.card),
    child: Center(
      child: Icon(Icons.volume_up_rounded, color: ColorManager.purple),
    ),
  );
}

Widget buildTitle({required String suraName}) {
  return Expanded(
    child: Text(
      'سورة ${suraName}',
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
