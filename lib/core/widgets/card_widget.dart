import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class CardWidget extends StatelessWidget {
  final String img;
  final String readerName;
  final Widget? icon;
  final IconData? arrowBack;
  final double? iconSize;

  final void Function()? onTap;
  const CardWidget({
    super.key,
    required this.img,
    required this.readerName,
    this.arrowBack,
    this.onTap,
    this.iconSize,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 65,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: ColorManager.card),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE8DFD7),
              blurRadius: 15,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8,
          children: [
            buildImg(img: img),
            buildTitle(title: readerName),
            SizedBox(child: icon),
            // Visibility(
            //   visible: arrowBack != null,
            //   child: Icon(arrowBack, size: 15, color: ColorManager.text),
            // ),
          ],
        ),
      ),
    );
  }

  Container buildImg({required String img}) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ColorManager.card,
      ),
      child: Center(child: SvgPicture.asset(img, height: iconSize ?? 30)),
    );
  }

  Widget buildTitle({required String title}) {
    return Expanded(
      child: Text(
        title,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.tajawal(
          color: ColorManager.black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
