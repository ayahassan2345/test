import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_cubit.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_state.dart';
import 'package:test/core/widgets/custom_header_widget.dart';
import 'package:test/features/azkar/presentation/sections/section1/form_field_section.dart';
import 'package:test/features/azkar/presentation/sections/section3/azkar_section.dart';
import 'package:test/core/color_manager.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AzkarCubit()..getAzkarCategories(),
      child: BlocBuilder<AzkarCubit, AzkarState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: ColorManager.bg,
            body: SafeArea(
              child: Column(
                children: [
                  CustomHeaderWidget(headerTitle: 'الأذكار'),
                  FormFieldSection(),
                  Gap(10),
                  AzkarSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
