import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:test/core/api_constant.dart';
import 'package:test/core/services/dio_provider.dart';
import 'package:test/quran_player/data/model/reciter_model/reciter_model.dart';

class AudioLibRepository {
  // static Future<RadioModel?> getRadio() async {
  //   try {
  //     var res = await DioProvider.get(path: ApiConstant.radio);
  //     if (res.statusCode == 200) {
  //       var json = res.data;
  //       return RadioModel.fromJson(json);
  //     } else {
  //       log('status code: ${res.statusCode.toString()}');
  //       return null;
  //     }
  //   } on DioException catch (exception) {
  //     exception.error;
  //     log('exception: ${exception.error.toString()}');
  //     return null;
  //   }
  // }

  static Future<ReciterModel?> getReciter() async {
    try {
      var res = await DioProvider.get(path: ApiConstant.reciter);
      if (res.statusCode == 200) {
        var json = res.data;
        return ReciterModel.fromJson(json);
      } else {
        log('status code: ${res.statusCode.toString()}');
        return null;
      }
    } on DioException catch (exception) {
      exception.error;
      log('exception: ${exception.error.toString()}');
      return null;
    }
  }
}
