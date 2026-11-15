import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:test/azkar_details/widgets/DhikrCounterButton.dart';
import 'package:test/core/color_manager.dart';

class DuaaDetails extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: Column(
        spacing: 15,
        children: [
          Gap(40),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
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
                Expanded(
                  child: Center(
                    child: Text(
                      'أذكار الأستيقاظ من النوم',
                      style: GoogleFonts.tajawal(
                        color: ColorManager.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Gap(40),
              ],
            ),
          ),
          AzkarDetailsSection(),
          AzkarDetailsSection(),
        ],
      ),
    );
  }
}

class AzkarDetailsSection extends StatefulWidget {
  const new({super.key});

  @override
  State<AzkarDetailsSection> createState() => _AzkarDetailsSectionState();
}

class _AzkarDetailsSectionState extends State<AzkarDetailsSection> {
  bool isCliked = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        padding: EdgeInsets.only(top: 15),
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
              child: Column(
                spacing: 5,
                children: [
                  Text(
                    '«اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ».',
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.tajawal(
                      color: ColorManager.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Divider(endIndent: 60, indent: 60, color: ColorManager.grey),
                  Text(
                    'من قالها موقنا بها حين يمسي فمات من ليلته دخل الجنة وكذلك اذا أصبح ',
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.tajawal(
                      color: ColorManager.text,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // DhikrCounterButton(),
            // InkWell(
            //   onTap: () {
            //     isCliked = true;
            //     setState(() {});
            //   },
            //   child: Container(
            //     height: 65,
            //     width: double.infinity,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.only(
            //         bottomLeft: Radius.circular(15),
            //         bottomRight: Radius.circular(15),
            //       ),
            //       color: ColorManager.card,
            //     ),
            //     child: isCliked == false
            //         ? Center(
            //             child: Row(
            //               spacing: 8,
            //               mainAxisAlignment: MainAxisAlignment.center,
            //               children: [
            //                 SvgPicture.asset(
            //                   'assets/images/vec25.svg',
            //                   height: 30,
            //                   color: ColorManager.black,
            //                 ),
            //                 Text(
            //                   '3',
            //                   style: GoogleFonts.tajawal(
            //                     color: ColorManager.black,
            //                     fontSize: 22,
            //                     fontWeight: FontWeight.w700,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           )
            //         : Center(
            //             child: Text(
            //               'أكتمل',
            //               style: GoogleFonts.tajawal(
            //                 color: ColorManager.black,
            //                 fontSize: 22,
            //                 fontWeight: FontWeight.w700,
            //               ),
            //             ),
            //           ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
