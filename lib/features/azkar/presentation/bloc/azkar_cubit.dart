import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/features/azkar/data/model/adhkar_category_model.dart';
import 'package:test/features/azkar/data/model/dhikr_model.dart';
import 'package:test/features/azkar/data/repo/azkar_repository.dart';
import 'package:test/features/azkar/presentation/bloc/azkar_state.dart';

class AzkarCubit extends Cubit<AzkarState> {
  AzkarCubit() : super(AzkarState());
  List<AdhkarCategoryModel> adhkarCategoryModel = [];
  List<DhikrModel> dhikrModel = [];
  void getAzkarCategories() async {
    emit(AzkarLoadingState());
    try {
      final result = await AzkarRepository.getAzkarCategories();
      if (result != null) {
        adhkarCategoryModel = result;
        emit(AzkarSuccessState());
      } else {
        emit(AzkarErrorState());
      }
    } catch (e) {
      if(isClosed) return;
      emit(AzkarErrorState());
    }
  }

  void getZekr() async {
    emit(AzkarLoadingState());
    try {
      final result = await AzkarRepository.getZekr();
      if (result != null) {
        dhikrModel = result;
        emit(AzkarSuccessState());
      } else {
        emit(AzkarErrorState());
      }
    } catch (e) {
      emit(AzkarErrorState());
    }
  }
}
