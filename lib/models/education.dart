import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    required this.title,
    this.educationImageUrl = '',
    this.id,
  });

  factory Education.fromJson(Map<String, dynamic> json) => _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  @JsonKey(defaultValue: '')
  final String educationImageUrl;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}