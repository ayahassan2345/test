class ReciterState {}

class LoadingReciterState extends ReciterState {}

class SuccessReciterState extends ReciterState {}

class ErrorReciterState extends ReciterState {}

class PlayReciterState extends ReciterState {}

class SliderPositionUpdated extends ReciterState {
  final Duration position;

  SliderPositionUpdated({required this.position});
}

class ClosePlayerReciterState extends ReciterState;