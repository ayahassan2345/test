import 'package:flutter/material.dart';
import 'package:test/features/home/sections/section3/prayer_time_widget.dart';

class PrayerTimeSection extends StatelessWidget {
  const PrayerTimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
        children: [
          PrayerTimeWidget(
            imgPath: 'assets/images/vec19.svg',
            name: 'الفجر',
            time: '05:44',
            size: 33,
          ),
          PrayerTimeWidget(
            imgPath: 'assets/images/vec6.svg',
            name: 'الشروق',
            time: '07:44',
            size: 33,
          ),
          PrayerTimeWidget(
            imgPath: 'assets/images/vec7.svg',
            name: 'الضهر',
            time: '12:44',
            size: 33,
          ),
          PrayerTimeWidget(
            imgPath: 'assets/images/vec20.svg',
            name: 'العصر',
            time: '4:07',
            size: 35,
          ),
          PrayerTimeWidget(
            imgPath: 'assets/images/vec5.svg',
            name: 'المغرب',
            time: '6:39',
            size: 37,
          ),
          PrayerTimeWidget(
            imgPath: 'assets/images/vec15.svg',
            name: 'العشاء',
            time: '7:56',
            size: 30,
          ),
        ],
      ),
    );
  }
}
