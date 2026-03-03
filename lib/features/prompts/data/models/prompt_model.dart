import '../../domain/entities/prompt_entity.dart';

class PromptTypeModel extends PromptType {
  const PromptTypeModel({
    required super.id,
    required super.title,
    required super.type,
  });

  factory PromptTypeModel.fromJson(Map<String, dynamic> json) {
    return PromptTypeModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
    };
  }
}
