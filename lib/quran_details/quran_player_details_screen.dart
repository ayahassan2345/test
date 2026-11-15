import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';
import 'package:test/features/azan/sura_player_bottom_sheet_widget.dart';
import 'package:test/quran_player/data/model/reciter_model/reciter.dart';
import 'package:test/quran_player/data/quran_model.dart';
import 'package:test/quran_player/presentation/bloc/reciter_cubit.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';
import 'package:test/quran_details/widget/quran_player_card_widget.dart';

class QuranPlayerDetailsScreen extends StatefulWidget {
  final List<Reciter> reciterList;
  final String readerName;
  final ReciterCubit cubit;
  final int reciterIndex;

  const QuranPlayerDetailsScreen({
    super.key,
    required this.reciterList,
    required this.readerName,
    required this.cubit,
    required this.reciterIndex,
  });

  @override
  State<QuranPlayerDetailsScreen> createState() =>
      _QuranPlayerDetailsScreenState();
}

class _QuranPlayerDetailsScreenState extends State<QuranPlayerDetailsScreen> {
  int? selectedIndex;
  int tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HeaderWidgetWithBack(headerTitle: widget.readerName),
            Expanded(
              child: BlocProvider.value(
                value: widget.cubit,
                child: BlocBuilder<ReciterCubit, ReciterState>(
                  builder: (context, state) {
                    return Stack(
                      children: [
                        ListView.builder(
                          padding: EdgeInsets.only(
                            bottom: selectedIndex != null ? 120 : 0,
                          ),
                          itemCount: surahs.length,
                          itemBuilder: (context, index) {
                            final surah = surahs[index];
                            return QuranPlayerCardWidget(
                              suraName: surah.name,
                              suraNumber: surah.number.toString(),
                              isPlaying: widget.cubit.isSurahPlaying(
                                surah.number,
                                widget.reciterIndex,
                              ),
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                  tapCount++;
                                  widget.cubit.onPlaySurah(
                                    reciterIndex: widget.reciterIndex,
                                    surahNumber: surahs[selectedIndex!].number,
                                  );
                                });

                                // widget.cubit.
                              },
                            );
                          },
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 700),
                            transitionBuilder: (child, animation) {
                              return SlideTransition(
                                position:
                                    Tween<Offset>(
                                      begin: const Offset(0, 1),
                                      end: Offset.zero,
                                    ).animate(
                                      CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      ),
                                    ),
                                child: child,
                              );
                            },
                            child: selectedIndex != null
                                ? SuraPlayerBottomSheetWidget(
                                    onPressedNext: () {
                                      widget.cubit.onClickNext();
                                    },
                                    icon: widget.cubit.isPlayingNow
                                        ? Icons.pause
                                        : Icons.play_arrow,
                                    onPressed: () {
                                      widget.cubit.onPlaySurah(
                                        reciterIndex: widget.reciterIndex,
                                        surahNumber:
                                            surahs[selectedIndex!].number,
                                      );
                                    },
                                    key: ValueKey(tapCount),
                                    suraName: surahs[selectedIndex!].name,
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
