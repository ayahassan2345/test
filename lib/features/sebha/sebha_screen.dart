import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class SebhaScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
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
                    'السبحة',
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
            Row(
              spacing: 8,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    color: ColorManager.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
                Container(
                  height: 120,
                  width: 250,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: ColorManager.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: ColorManager.card, width: 1.5),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'اللـة أكبر',
                          style: GoogleFonts.tajawal(
                            color: ColorManager.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    color: ColorManager.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: ColorManager.card,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.repeat_rounded, color: ColorManager.purple),
                ),
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: ColorManager.card,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.replay_outlined,
                    color: ColorManager.purple,
                  ),
                ),
              ],
            ),
            Gap(95),
            bulidSebha(),
          ],
        ),
      ),
    );
  }

  SizedBox bulidSebha() {
    return SizedBox(
      height: 340,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/sebha.jpg',
                width: 340,
                fit: BoxFit.contain,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'اللـة أكبر',
                    style: GoogleFonts.tajawal(
                      color: ColorManager.black,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '30 / 0',
                    style: GoogleFonts.tajawal(
                      color: ColorManager.black,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),

          Positioned(
            top: -75,
            right: 153,
            child: SvgPicture.asset(
              'assets/images/vec24.svg',
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
