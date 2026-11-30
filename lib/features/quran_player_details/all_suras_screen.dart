import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';
import 'package:test/features/quran_player_details/sura_player_audio_screen.dart';
import 'package:test/quran_player/data/quran_model.dart';
import 'package:test/features/quran_player_details/widget/sura_card_widget.dart';
import 'package:test/quran_player/presentation/bloc/reciter_cubit.dart';

class AllSurasScreen extends StatefulWidget {
  final String readerName;
  final int readerIndex;

  const AllSurasScreen({
    super.key,
    required this.readerName,
    required this.readerIndex, 
  });

  @override
  State<AllSurasScreen> createState() => _AllSurasScreenState();
}

class _AllSurasScreenState extends State<AllSurasScreen> {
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
            HeaderWidgetWithBack(
              headerTitle: widget.readerName,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: Stack(
                children: [
                  ListView.builder(
                    padding: EdgeInsets.only(
                      bottom: selectedIndex != null ? 120 : 0,
                    ),
                    itemCount: surahs.length,
                    itemBuilder: (context, index) {
                      final surah = surahs[index];
                      return SuraCardWidget(
                        suraName: surah.name,
                        suraNumber: surah.number.toString(),
                        onTap: () {
                          final reciterCubit = context.read<ReciterCubit>();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return BlocProvider.value(
                                  value: reciterCubit,
                                  child: SuraPlayerAudioScreen(
                                    readerIndex: widget.readerIndex,
                                    surahNumber: surah.number,
                                    suraName: surah.name,
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
