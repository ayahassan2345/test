import 'dart:convert';
import 'dart:developer';
import 'package:flutter/services.dart';
import 'package:test/features/azkar/data/model/adhkar_category_model.dart';
import 'package:test/features/azkar/data/model/dhikr_model.dart';

class AzkarRepository {
  static Future<List<AdhkarCategoryModel>?> getAzkarCategories() async {
    try {
      String data = await rootBundle.loadString('assets/data/azkar.json');
      List<dynamic> jsonList = jsonDecode(data);
      List<AdhkarCategoryModel> adhkarCategoryModel = jsonList.map((json) {
        return AdhkarCategoryModel.fromJson(json);
      }).toList();
      log('model : $adhkarCategoryModel');
      return adhkarCategoryModel;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<List<DhikrModel>?> getZekr() async {
    try {
      String data = await rootBundle.loadString('assets/data/azkar.json');
      List<dynamic> jsonList = jsonDecode(data);
      List<DhikrModel> dhikrModel = jsonList.map((json) {
        return DhikrModel.fromJson(json);
      }).toList();
      log('model : $dhikrModel');
      return dhikrModel;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
