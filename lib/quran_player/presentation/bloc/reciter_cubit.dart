import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:test/quran_player/data/model/reciter_model/reciter.dart';
import 'package:test/quran_player/data/repository/radio_repository.dart';
import 'package:test/quran_player/presentation/bloc/reciter_state.dart';

class ReciterCubit extends Cubit<ReciterState> {
  ReciterCubit() : super(ReciterState()) {
    // لما السورة تخلص الأيقونة ترجع play
    _sub = player.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        currentPlayingSurah = null;
        currentReciterIndex = null;
        isPlayingNow = false;
        emit(PlayReciterState());
      }
    });
  }

  List<Reciter> reciterList = [];

  final player = AudioPlayer();
  StreamSubscription<PlayerState>? _sub;

  int? currentPlayingSurah;
  int? currentReciterIndex;
  bool isPlayingNow = false;

  bool isSurahPlaying(int surahNumber, int reciterIndex) =>
      currentPlayingSurah == surahNumber &&
      currentReciterIndex == reciterIndex &&
      isPlayingNow;

  Future<void> getReciter() async {
    emit(LoadingReciterState());

    final model = await RadioRepository.getReciter();
    if (model == null) {
      emit(ErrorReciterState());
      return;
    }
    reciterList = model.reciters ?? [];
    emit(SuccessReciterState());
  }

  Future<void> onPlaySurah({
    int? surahNumber,
    required int reciterIndex,
  }) async {
    try {
      if (currentPlayingSurah == surahNumber &&
          currentReciterIndex == reciterIndex) {
        if (isPlayingNow) {
          isPlayingNow = false;
          emit(PlayReciterState());
          await player.pause();
        } else {
          isPlayingNow = true;
          emit(PlayReciterState());
          player.play();
        }
        return;
      }
      await player.stop();
      currentPlayingSurah = surahNumber;
      currentReciterIndex = reciterIndex;
      isPlayingNow = true;
      emit(PlayReciterState());
      final server = reciterList[reciterIndex].moshaf!.first.server!;
      final surahCode = surahNumber.toString().padLeft(3, '0');
      await player.setUrl('$server$surahCode.mp3');
      if (!isPlayingNow || currentPlayingSurah != surahNumber) return;
      player.play();
    } catch (e) {
      log('Play error: $e');
      currentPlayingSurah = null;
      currentReciterIndex = null;
      isPlayingNow = false;
      emit(PlayReciterState());
    }
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await player.stop();
    await player.dispose();
    await super.close();
  }

  Future<void> onClickNext() async {
    if (currentPlayingSurah == null || currentReciterIndex == null) return;
    if (currentPlayingSurah! >= 114) return;
    await onPlaySurah(
      surahNumber: currentPlayingSurah! + 1,
      reciterIndex: currentReciterIndex!,
    );
  }

  Future<void> onClickPrevious() async {
    if (currentPlayingSurah == null || currentReciterIndex == null) return;
    if (currentPlayingSurah! <= 1) return;
    await onPlaySurah(
      surahNumber: currentPlayingSurah! - 1,
      reciterIndex: currentReciterIndex!,
    );
  }
}

// int currentSura = 1;

// Future<void> onPlayReciter({required int index}) async {
//   log('index : $index');
//   isPlay[index] = !isPlay[index];
//   emit(PlayReciterState());
//   if (isPlay[index]) {
//     await player.setUrl('${reciterList[index].moshaf?.first.server}001.mp3');
//     player.play();
//   } else {
//     await player.pause();
//   }
// }

// onChangedIndicator(value) {
//   val = value;
//   emit(ChangeIndicatorState());
//   if (value == 1) {
//     getRadio();
//   } else {
//     getReciter();
//   }
// }

// TextStyle indicatorStyle(int index) {
//   TextStyle style = TextStyle(
//     fontSize: 16,
//     fontWeight: FontWeight.bold,
//     color: AppColor.black,
//   );
//   bool isSelected = val == index;
//   return isSelected ? style : style.copyWith(color: AppColor.white);
// }

// Future<void> getRadio() async {
//   emit(LoadingRadioState());
//   RadioModel? model = await RadioRepository.getRadio();
//   if (model == null) {
//     emit(ErrorRadioState());
//     return;
//   } else {
//     radioList = model.radios ?? [];
//     emit(SuccessRadioState());
//     isPlay = List.filled(radioList.length, false);
//     mute = List.filled(radioList.length, false);
//   }
// }

// Future<void> onPlayRadio({required int index}) async {
//   isPlay[index] = !isPlay[index];
//   emit(PlayRadioState());
//   if (isPlay[index]) {
//     await player.setUrl('${radioList[index].url}');
//     player.play();
//   } else {
//     await player.pause();
//   }
// }

// Future<void> onMuteRadio({required int index}) async {
//   if (isPlay[index] == true) {
//     mute[index] = !mute[index];
//     if (mute[index]) {
//       await player.setVolume(0);
//     } else {
//       await player.setVolume(0.5);
//     }
//     emit(MuteRadioState());
//   }
// }

// Future<void> onNext({required int index}) async {
//   if (isPlay[index] == true) {
//     if (currentSura <= 114) {
//       currentSura++;
//       log('currentSura :${currentSura.toString()}');
//       emit(NextSuraState());
//       String formate = currentSura.toString().padLeft(3, '0');
//       log('formate: $formate');
//       await player.setUrl(
//         '${reciterList[index].moshaf?.first.server}$formate.mp3',
//       );
//       player.play();
//     }
//   }
// }

// Future<void> onPrevious({required int index}) async {
// if (isPlay[index] == true) {
//   if (currentSura > 1) {
//     currentSura--;
//     log('currentSura :${currentSura.toString()}');
//     emit(PreviosSuraState());
//     String formate = currentSura.toString().padLeft(3, '0');
//     log('formate: $formate');
//     await player.setUrl(
//       '${reciterList[index].moshaf?.first.server}$formate.mp3',
//     );
//     player.play();
//   }
// }
// }
