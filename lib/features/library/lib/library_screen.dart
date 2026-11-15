import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/custom_header_widget.dart';
import 'package:test/features/library/lib/sections/section1/lib_card_section.dart';
import 'package:test/features/library/lib/sections/section2/live_section.dart';

class LibraryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomHeaderWidget(headerTitle: 'المكتبة الصوتية'),
            LibCardSection(),
            Gap(35),
            LiveSection(),
          ],
        ),
      ),
    );
  }
}
