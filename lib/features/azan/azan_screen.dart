import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:test/features/azan/bottom_sheet_widget.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/card_widget.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';

class AzanScreen extends StatefulWidget {
  const AzanScreen({super.key});

  @override
  State<AzanScreen> createState() => _AzanScreenState();
}

class _AzanScreenState extends State<AzanScreen> {
  bool showWidget = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          children: [
            HeaderWidgetWithBack(headerTitle: 'اختر صوت'),
            Gap(20),
            CardWidget(
              img: 'assets/images/vec13.svg',
              readerName: 'محمد رفعت',
              onTap: () {
                showWidget = true;
                setState(() {});
              },
            ),
            Spacer(),
            AnimatedSlide(
              offset: showWidget ? Offset.zero : const Offset(0, 1),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              child: BottomSheetWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
