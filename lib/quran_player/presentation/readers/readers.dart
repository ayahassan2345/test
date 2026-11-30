import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/card_widget.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';
import 'package:test/core/widgets/snackbar.dart';
import 'package:test/features/quran_player_details/all_suras_screen.dart';
import 'package:test/quran_player/presentation/bloc/reciter_cubit.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';

class ReadersScreen extends StatelessWidget {
  const ReadersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReciterCubit()..getReciter(),
      child: Scaffold(
        backgroundColor: ColorManager.bg,
        body: SafeArea(
          child: Column(
            spacing: 20,
            children: [
              HeaderWidgetWithBack(
                headerTitle: 'القران الكريم',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              BlocListener<ReciterCubit, ReciterState>(
                listener: (context, state) {
                  if (state is ErrorReciterState) {
                    return CustomSnackBar.show(
                      context: context,
                      message: 'message',
                    );
                  }
                },
                child: BlocBuilder<ReciterCubit, ReciterState>(
                  builder: (context, state) {
                    var cubit = context.read<ReciterCubit>();
                    if (state is LoadingReciterState) {
                      return Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: ColorManager.purple,
                          ),
                        ),
                      );
                    } else {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: cubit.reciters.length,
                          itemBuilder: (context, index) {
                            return CardWidget(
                              img: 'assets/images/vec10.svg',
                              readerName:
                                  cubit.reciters[index].name ?? 'no data',
                              arrowBack: Icons.arrow_forward_ios_outlined,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return BlocProvider.value(
                                        value: cubit,
                                        child: AllSurasScreen(
                                          readerIndex: index,
                                          readerName:
                                              cubit.reciters[index].name ?? '',
                                        ),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
