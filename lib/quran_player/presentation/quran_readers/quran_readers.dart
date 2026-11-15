import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/card_widget.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';
import 'package:test/quran_player/presentation/bloc/reciter_cubit.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';
import 'package:test/quran_details/quran_player_details_screen.dart';

class QuranReadersScreen extends StatelessWidget {
const QuranReadersScreen({super.key});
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
              HeaderWidgetWithBack(headerTitle: 'القران الكريم'),
              BlocBuilder<ReciterCubit, ReciterState>(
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
                        itemCount: cubit.reciterList.length,
                        itemBuilder: (context, index) {
                          return CardWidget(
                            img: 'assets/images/vec10.svg',
                            title: cubit.reciterList[index].name ?? 'no data',
                            arrowBack: Icons.arrow_forward_ios_outlined,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return QuranPlayerDetailsScreen(
                                      reciterIndex: index,
                                      cubit: cubit,
                                      reciterList: cubit.reciterList,
                                      readerName:
                                          cubit.reciterList[index].name ?? '',
                                    );
                                  },
                                ),
                              );
                            },
                            // icon: IconButton(
                            //   onPressed: () {
                            //     // cubit.onPlayReciter(index: index);
                            //   },
                            //   icon: Icon(
                            //     cubit.isPlay[index] == false
                            //         ? Icons.play_circle_fill_outlined
                            //         : Icons.pause_circle_filled_outlined,
                            //     color: ColorManager.purple,
                            //     size: 35,
                            //   ),
                            // ),
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
