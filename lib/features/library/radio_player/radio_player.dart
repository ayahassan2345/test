import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/card_widget.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';

class RadioPlayerScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          children: [
            HeaderWidgetWithBack(headerTitle: 'الراديو'),
            Gap(20),
            CardWidget(
              img: 'assets/images/vec9.svg',
              readerName: 'اذاعة القران الكريم (القاهرة)',
            ),
          ],
        ),
      ),
    );
  }
}
