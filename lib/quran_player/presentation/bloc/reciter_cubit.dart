import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:test/quran_player/data/model/reciter_model/reciter.dart';
import 'package:test/quran_player/data/repository/audio_lib_repository.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';

class ReciterCubit extends Cubit<ReciterState> {
  ReciterCubit() : super(LoadingReciterState());
  List<Reciter> reciters = [];
  List<bool> isPlaying = [];
  int? _currentSurah;
  final player = AudioPlayer();
  Duration sliderPosition = Duration.zero;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  StreamSubscription? positionSub;
  StreamSubscription? durationSub;

  Future<void> closeAudio({required int surahNumber}) async {
    isPlaying[surahNumber] = false;
    await player.stop();
    duration = Duration.zero;
    position = Duration.zero;
    emit(ClosePlayerReciterState());
  }

  Future<void> getReciter() async {
    emit(LoadingReciterState());
    try {
      var reciterModel = await AudioLibRepository.getReciter();
      if (reciterModel == null) {
        emit(ErrorReciterState());
        return;
      }
      reciters = reciterModel.reciters ?? [];
      isPlaying = List.filled(115, false);
      emit(SuccessReciterState());
    } catch (e) {
      log('eRROE:$e.toString()}');
    }
  }

  Future<void> onPlay({
    required int readerIndex,
    required int surahNumber,
  }) async {
    if (isPlaying[surahNumber]) {
      isPlaying[surahNumber] = false;
      emit(PlayReciterState());
      await player.pause();
    } else {
      if (_currentSurah != surahNumber) {
        final server = reciters[readerIndex].moshaf?.first.server;
        if (server == null) return;
        final fileName = surahNumber.toString().padLeft(3, '0');
        await player.setUrl('$server$fileName.mp3');
        _currentSurah = surahNumber;
      }
      isPlaying[surahNumber] = true;
      emit(PlayReciterState());
      await player.play();
    }
    if (isClosed) return;
    if (player.processingState == ProcessingState.completed) {
      isPlaying[surahNumber] = false;
      _currentSurah = null;
      emit(PlayReciterState());
    }
  }

  void listenToPlayer() {
    positionSub = player.positionStream.listen((p) {
      position = p;
      if (!isClosed) emit(PlayReciterState());
    });
    durationSub = player.durationStream.listen((d) {
      duration = d ?? Duration.zero;
      if (!isClosed) emit(PlayReciterState());
    });
  }

  Future<void> seekTo(Duration position) async {
    await player.seek(position);
  }

  void updateSliderPosition(Duration newPosition) {
    sliderPosition = newPosition;
    emit(SliderPositionUpdated(position: position));
  }
}
