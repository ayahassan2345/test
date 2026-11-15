import 'package:flutter/material.dart';
import 'package:test/features/azkar/presentation/azkar_screen.dart';
import 'package:test/features/home/home_screen.dart';
import 'package:test/features/library/lib/library_screen.dart';
import 'package:test/features/main_layer/bottom_navigation.dart';
import 'package:test/features/mushaf/mushaf_screen.dart';
import 'package:test/features/setting/setting.dart';

class MainLayer extends StatefulWidget {
  const MainLayer({super.key});

  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    AzkarScreen(),
    MushafScreen(),
    LibraryScreen(),
    Setting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigation(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
