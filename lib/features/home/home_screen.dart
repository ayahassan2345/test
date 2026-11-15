import 'package:flutter/material.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/features/home/sections/section2/next_pray_section.dart';
import 'package:test/features/home/sections/section4/card_section.dart';
import 'package:test/features/home/sections/section5/read_quran_section.dart';
import 'package:test/features/home/sections/section6/qoute_section.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            spacing: 10,
            children: [
              NextPraySection(),
              CardSection(),
              ContinueReadSection(),
              QouteSection(),
            ],
          ),
        ),
      ),
    );
  }
}
