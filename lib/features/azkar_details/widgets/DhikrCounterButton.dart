import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class DhikrCounterButton extends StatefulWidget {
  final int count;

  const DhikrCounterButton({super.key, required this.count});

  @override
  State<DhikrCounterButton> createState() => _DhikrCounterButtonState();
}

class _DhikrCounterButtonState extends State<DhikrCounterButton>
    with SingleTickerProviderStateMixin {
  late int currentCount;

  bool isPressed = false;

  @override
  void initState() {
    super.initState();
    currentCount = widget.count;
  }

  @override
  void didUpdateWidget(covariant DhikrCounterButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    // تحديث العداد لو بيانات الذكر اتغيرت
    if (oldWidget.count != widget.count) {
      currentCount = widget.count;
    }
  }

  Future<void> _decrement() async {
    if (currentCount <= 0) return;

    setState(() {
      isPressed = true;
      currentCount--;
    });

    await Future.delayed(const Duration(milliseconds: 100));

    if (!mounted) return;

    setState(() {
      isPressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _decrement,
      child: AnimatedScale(
        scale: isPressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          height: 65,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isPressed
                ? ColorManager.card.withValues(alpha: 0.75)
                : ColorManager.card,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: currentCount != 0,
                  child: SvgPicture.asset(
                    'assets/images/vec25.svg',
                    height: 30,
                    colorFilter: ColorFilter.mode(
                      ColorManager.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                const SizedBox(width: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: FadeTransition(opacity: animation, child: child),
                    );
                  },
                  child: Text(
                    currentCount == 0 ? 'أكتمل' : currentCount.toString(),
                    key: ValueKey(currentCount),
                    style: GoogleFonts.tajawal(
                      color: ColorManager.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
