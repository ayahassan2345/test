import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class SuraPlayerBottomSheetWidget extends StatelessWidget {
  final String suraName;
  final void Function()? onPressed;
  final void Function()? onPressedNext;
  final IconData icon;
  const SuraPlayerBottomSheetWidget({
    super.key,
    required this.suraName,
    this.onPressed,
    required this.icon,
    this.onPressedNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 170,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(color: ColorManager.bg),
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
                  Text(
                    suraName,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: onPressedNext,
                    icon: Icon(Icons.skip_next_rounded, size: 35),
                    color: ColorManager.purple,
                  ),
                  Center(child: playerButton(height: 50, width: 50)),
                  IconButton(
                    onPressed: onPressed,
                    icon: Icon(Icons.skip_previous_rounded, size: 35),
                    color: ColorManager.purple,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container playerButton({
    required double height,
    required double width,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ColorManager.purple,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon),
        color: ColorManager.white,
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
