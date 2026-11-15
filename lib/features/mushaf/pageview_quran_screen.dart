import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';
import 'package:test/core/color_manager.dart';

class PageviewQuranScreen extends StatelessWidget {
  final int initialPage;

  const PageviewQuranScreen({super.key, required this.initialPage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // back(context),
            Expanded(
              child: PageviewQuran(
                theme: QcfThemeData(
                  pageBackgroundColor: ColorManager.bg,
                  headerTextColor: ColorManager.black,
                  verseNumberColor: ColorManager.purple,
                  verseTextColor: ColorManager.black,
                  basmalaColor: ColorManager.black,
                ),
                initialPageNumber: initialPage,
                onPageChanged: (page) {
                  // التعامل مع تغيّر الصفحة (1..604)
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container back(BuildContext context) {
    return Container(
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
    );
  }
}
