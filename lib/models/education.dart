import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    required this.title,
    this.thumbnail = '',
    this.category = 'Primary',
    this.id,
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  @JsonKey(defaultValue: 'Full-Time')
  final String category;
  @JsonKey(defaultValue: '')
  final String thumbnail;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
