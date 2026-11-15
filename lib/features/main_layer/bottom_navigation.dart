import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(color: ColorManager.bg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavItem(
            img: 'assets/images/vec12.svg',
            label: 'الرئيسية',
            isSelected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            img: 'assets/images/vec2.svg',
            label: 'الأذكار',
            isSelected: currentIndex == 1,
            onTap: () => onTap(1),
            height: 37,
            width: 37,
          ),
          _NavItem(
            img: 'assets/images/vec10.svg',
            label: 'المصحف',
            isSelected: currentIndex == 2,
            onTap: () => onTap(2),
          ),

          _NavItem(
            img: 'assets/images/vec18.svg',
            label: 'المكتبة',
            isSelected: currentIndex == 3,
            onTap: () => onTap(3),
          ),
          _NavItem(
            img: 'assets/images/vec8.svg',
            label: 'الاعدادات',
            isSelected: currentIndex == 4,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String img;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final double? height;
  final double? width;

  const _NavItem({
    required this.img,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: isSelected ? 80 : 75,
        height: 112,
        child: Column(
          spacing: 6,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
              decoration: BoxDecoration(
                color: isSelected ? ColorManager.card : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: SvgPicture.asset(
                  img,
                  width: width ?? 30,
                  height: height ?? 30,
                  colorFilter: ColorFilter.mode(
                    isSelected ? ColorManager.purple : ColorManager.grey,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            Text(
              label,
              style: GoogleFonts.tajawal(
                color: ColorManager.black,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
