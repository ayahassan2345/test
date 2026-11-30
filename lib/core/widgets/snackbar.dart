import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../color_manager.dart';

class CustomSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    IconData icon = Icons.check_circle_outline_rounded,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ColorManager.purple,
        elevation: 4,
        margin: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 15,
        ),
        duration: const Duration(seconds: 3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: ColorManager.card,
            width: 1,
          ),
        ),
        content: Row(
          textDirection: TextDirection.rtl,
          children: [
            Icon(
              icon,
              color: ColorManager.white,
              size: 23,
            ),
            const Gap(12),
            Expanded(
              child: Text(
                message,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}