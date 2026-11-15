import 'package:flutter/material.dart';
import 'package:test/features/library/lib/sections/section1/lib_card_widget.dart';
import 'package:test/quran_player/presentation/quran_readers/quran_readers.dart';
import 'package:test/features/library/radio_player/radio_player.dart';

class LibCardSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        LibCardWidget(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return QuranReadersScreen();
                },
              ),
            );
          },
          title: 'القران الكريم',
          img: 'assets/images/vec10.svg',
        ),
        LibCardWidget(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return RadioPlayerScreen();
                },
              ),
            );
          },
          title: 'الراديو',
          img: 'assets/images/vec9.svg',
        ),
      ],
    );
  }
}
