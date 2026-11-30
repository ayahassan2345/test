import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/core/color_manager.dart';
import 'package:test/core/widgets/header_widget_with_back.dart';
import 'package:test/quran_player/data/model/reciter_model/reciter.dart';
import 'package:test/quran_player/presentation/bloc/reciter_cubit.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';

class SuraPlayerAudioScreen extends StatefulWidget {
  final String suraName;
  final int readerIndex;
  final int surahNumber;
  const SuraPlayerAudioScreen({
    super.key,
    required this.suraName,
    required this.readerIndex,
    required this.surahNumber,
  });

  @override
  State<SuraPlayerAudioScreen> createState() => _SuraPlayerAudioScreenState();
}

class _SuraPlayerAudioScreenState extends State<SuraPlayerAudioScreen> {
  @override
  void initState() {
    super.initState();
    var cubit = context.read<ReciterCubit>();
    cubit.listenToPlayer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.bg,
      body: BlocBuilder<ReciterCubit, ReciterState>(
        builder: (context, state) {
          var cubit = context.read<ReciterCubit>();
          return SafeArea(
            child: Column(
              children: [
                HeaderWidgetWithBack(
                  headerTitle: 'سورة ${widget.suraName}',
                  onPressed: () async {
                    await cubit.closeAudio(surahNumber: widget.surahNumber);
                    Navigator.pop(context);
                  },
                ),
                Gap(50),
                Column(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: ColorManager.card),
                      ),
                      child: Column(
                        children: [
                          Gap(30),
                          SvgPicture.asset(
                            'assets/images/vec10.svg',
                            height: 250,
                            color: ColorManager.purple,
                          ),
                          Gap(30),
                          Divider(
                            color: ColorManager.card,
                            endIndent: 25,
                            indent: 25,
                          ),
                          Container(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Text(
                                  'سورة ${widget.suraName}',
                                  style: GoogleFonts.tajawal(
                                    color: ColorManager.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Gap(10),
                                slider(context, cubit: cubit),
                                Gap(10),
                                playerButton(
                                  cubit: cubit,
                                  readerIndex: widget.readerIndex,
                                  surahNumber: widget.surahNumber,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget playerButton({
    required ReciterCubit cubit,
    required int readerIndex,
    required int surahNumber,
  }) {
    return Row(
      spacing: 20,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.skip_next_rounded, size: 30, color: ColorManager.purple),
        Center(
          child: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorManager.purple,
            ),
            child: Center(
              child: IconButton(
                onPressed: () {
                  cubit.onPlay(
                    readerIndex: readerIndex,
                    surahNumber: surahNumber,
                  );
                },
                icon: Icon(
                  cubit.isPlaying[surahNumber]
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  size: 25,
                ),
                color: ColorManager.white,
              ),
            ),
          ),
        ),
        Icon(Icons.skip_previous_rounded, size: 30, color: ColorManager.purple),
      ],
    );
  }

  Directionality slider(BuildContext context, {required ReciterCubit cubit}) {
    String formatDuration(Duration duration) {
      // 5 - '5' - '05'
      String twoDigits(int n) => n.toString().padLeft(2, '0');

      final minutes = twoDigits(duration.inMinutes.remainder(60));
      final seconds = twoDigits(duration.inSeconds.remainder(60));

      return '$minutes:$seconds';
    }

    final position = cubit.position.inSeconds.toDouble();
    final duration = cubit.duration.inSeconds.toDouble();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: [
          Text(
            formatDuration(cubit.position),
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                activeTrackColor: ColorManager.purple,
                inactiveTrackColor: Colors.grey,
                thumbColor: ColorManager.purple,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                overlayShape: SliderComponentShape.noOverlay,
              ),
              child: Slider(
                value: duration == 0 ? 0 : position.clamp(0, duration),
                min: 0,
                max: duration > 0 ? duration : 1,
                onChanged: (value) {
                  cubit.updateSliderPosition(Duration(seconds: value.toInt()));
                },
                onChangeEnd: (value) {
                  cubit.seekTo(Duration(seconds: value.toInt()));
                },
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            formatDuration(cubit.duration),
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
