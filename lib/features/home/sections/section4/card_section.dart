import 'package:flutter/material.dart';
import 'package:test/features/azan/azan_screen.dart';
import 'package:test/features/mushaf/duaa/duaa.dart';
import 'package:test/features/qbla/qbla.dart';
import 'package:test/features/sebha/sebha_screen.dart';
import 'package:test/features/home/sections/section4/card_widget.dart';

class CardSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            spacing: 5,
            children: [
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return DuaaScreen();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec14.svg',
                title: 'الأدعية',
              ),
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return AzanScreen();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec13.svg',
                title: 'الأذان',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            spacing: 5,
            children: [
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Qbla();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec11.svg',
                title: 'القبلة',
              ),
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SebhaScreen();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec4.svg',
                title: 'السبحة',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            spacing: 5,
            children: [
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Qbla();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec10.svg',
                title: 'القران الكريم',
              ),
              CardWidget(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SebhaScreen();
                      },
                    ),
                  );
                },
                icon: 'assets/images/vec9.svg',
                title: 'الراديو',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
