import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/features/library/lib/sections/section2/live_card_widget.dart';

class LiveSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          buildTitle(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 8,
              children: [LiveCardWidget(), LiveCardWidget()],
            ),
          ),
        ],
      ),
    );
  }

  Text buildTitle() {
    return Text(
      'البث المباشر',
      style: GoogleFonts.tajawal(
        color: ColorManager.black,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
