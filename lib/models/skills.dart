import 'package:json_annotation/json_annotation.dart';

part 'skills.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Skills {
  const Skills({
    required this.title,
    required this.description,
    this.id,
    this.category = 'Soft-Skill',
  });

  factory Skills.fromJson(Map<String, dynamic> json) => _$SkillsFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  @JsonKey(defaultValue: 'Full-Time')
  final String category;

  Map<String, dynamic> toJson() => _$SkillsToJson(this);
}
