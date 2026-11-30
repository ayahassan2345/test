import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.3),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: Container(
          width: double.infinity,
          height: 190,
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: ColorManager.bg),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.white,
              border: Border.all(color: ColorManager.card, width: 1.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Center(
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            color: ColorManager.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: ColorManager.card),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.check,
                              color: ColorManager.text,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'محمد رفعت',
                        style: GoogleFonts.tajawal(
                          color: ColorManager.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  slider(context),
                  Spacer(),
                  Center(
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorManager.purple,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.play_arrow,
                          color: ColorManager.white,
                          size: 25,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget slider(BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            Text(
              '0:01',
              style: GoogleFonts.cairo(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 3,

                  activeTrackColor: const Color(0xffC9C8C6),
                  inactiveTrackColor: const Color(0xffC9C8C6),
                  thumbColor: ColorManager.slider,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),

                  overlayShape: SliderComponentShape.noOverlay,
                ),
                child: Slider(value: 0, min: 0, max: 1, onChanged: (value) {}),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '3:35',
              style: GoogleFonts.cairo(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: ColorManager.black,
              ),
            ),
          ],
        ),
      );
  }
}
