import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/features/azkar/data/model/dhikr_model.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_cubit.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_state.dart';
import 'package:test/features/azkar_details/sections/AzkarDetailsSection.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';

class AzkarDetailsScreen extends StatelessWidget {
  final String category;
  final List<DhikrModel> adhkar;
  const AzkarDetailsScreen({
    super.key,
    required this.category,
    required this.adhkar,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AzkarCubit()..getAzkarCategories(),
      child: BlocBuilder<AzkarCubit, AzkarState>(
        builder: (context, state) {
          // var cubit = context.read<AzkarCubit>();
          // List<DhikrModel> data = cubit.dhikrModel;
          return Scaffold(
            backgroundColor: ColorManager.bg,
            body: SafeArea(
              child: Column(
                spacing: 15,
                children: [
                  HeaderWidgetWithBack(headerTitle: category),
                  Expanded(
                    child: ListView.builder(
                      itemCount: adhkar.length,
                      itemBuilder: (context, index) {
                        return AzkarDetailsSection(
                          zekrContent: adhkar[index].text,
                          count: adhkar[index].count,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
