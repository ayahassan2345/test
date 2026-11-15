import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/utils.dart';

class ContinueReadSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 15),
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: ColorManager.card,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [Utils.buttonBoxShadow],
      ),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          quranImg(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [continueRead(), suraName()],
          ),
          Spacer(),
          buidArrowBack(),
        ],
      ),
    );
  }

  Text suraName() {
    return Text(
      '(الآية 28) - سورة الكـهف',
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Text continueRead() {
    return Text(
      'متابعة القراءة',
      style: GoogleFonts.tajawal(
        color: ColorManager.purple,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Container quranImg() {
    return Container(
      height: 80,
      width: 80,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: ColorManager.white,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        height: 45,
        width: 45,
        'assets/images/vec21.svg',
        color: ColorManager.purple,
      ),
    );
  }

  Icon buidArrowBack() =>
      Icon(Icons.arrow_forward_ios, size: 30, color: ColorManager.purple);
}
