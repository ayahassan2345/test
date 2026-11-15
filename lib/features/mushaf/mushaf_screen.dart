import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/custom_header_widget.dart';
import 'package:test/features/mushaf/sura_card_widget.dart';

class MushafScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        child: Column(
          children: [
            CustomHeaderWidget(headerTitle: 'المصحف'),
            Expanded(
              child: ListView.separated(
                itemCount: 114,
                separatorBuilder: (_, __) => const Gap(10),
                itemBuilder: (context, index) =>
                    SuraCardWidget(suraNumber: index + 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
