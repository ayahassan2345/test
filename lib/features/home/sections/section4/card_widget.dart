import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/utils.dart';

class CardWidget extends StatelessWidget {
  final String icon;
  final String title;
  final void Function()? onTap;
  const CardWidget({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 80,
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
          decoration: BoxDecoration(
            color: ColorManager.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ColorManager.card, width: 1.5),
            boxShadow: [Utils.cardBoxShadow],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [img(), buildTitle()],
          ),
        ),
      ),
    );
  }

  Text buildTitle() {
    return Text(
      title,
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Container img() {
    return Container(
      height: 75,
      width: 75,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ColorManager.card,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        height: 35,
        width: 35,
        icon,
        color: ColorManager.purple,
      ),
    );
  }
}
