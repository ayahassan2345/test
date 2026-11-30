import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_cubit.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_state.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/card_widget.dart';
import 'package:test/features/azkar_details/azkar_details_screen.dart';

class AzkarSection extends StatelessWidget {
  const AzkarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AzkarCubit, AzkarState>(
      builder: (context, state) {
        var cubit = context.read<AzkarCubit>();
        var data = cubit.adhkarCategoryModel;

        if (state is AzkarLoadingState) {
          return Expanded(
            child: Center(
              child: CircularProgressIndicator(color: ColorManager.purple),
            ),
          );
        } else {
          return Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return CardWidget(
                  img: 'assets/images/vec22.svg',
                  readerName: data[index].category,
                  arrowBack: Icons.arrow_forward_ios_outlined,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return AzkarDetailsScreen(
                            category: data[index].category,
                            adhkar: data[index].adhkar,
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          );
        }
      },
    );
  }
}
