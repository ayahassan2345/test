import 'dhikr_model.dart';

class AdhkarCategoryModel {
  final int id;
  final String category;
  final String? audio;
  final String? filename;
  final List<DhikrModel> adhkar;

  const AdhkarCategoryModel({
    required this.id,
    required this.category,
    this.audio,
    this.filename,
    required this.adhkar,
  });

  factory AdhkarCategoryModel.fromJson(Map<String, dynamic> json) {
    return AdhkarCategoryModel(
      id: json['id'] as int,
      category: json['category'] as String,
      audio: json['audio'] as String?,
      filename: json['filename'] as String?,
      adhkar: (json['array'] as List<dynamic>)
          .map((item) => DhikrModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'audio': audio,
      'filename': filename,
      'array': adhkar.map((item) => item.toJson()).toList(),
    };
  }
}
