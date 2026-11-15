import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';

class FormFieldSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: SizedBox(
        height: 54,
        child: TextFormField(
          decoration: InputDecoration(
            hint: Text(
              'بحث',
              textDirection: TextDirection.rtl,
              style: GoogleFonts.tajawal(
                color: ColorManager.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            prefixIcon: Icon(Icons.search, color: ColorManager.text),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: ColorManager.card, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: ColorManager.card, width: 1.5),
            ),
          ),
        ),
      ),
    );
  }
}
