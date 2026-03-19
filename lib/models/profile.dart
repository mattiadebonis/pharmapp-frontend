import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

@JsonEnum(valueField: 'name')
enum ProfileType {
  @JsonValue('own')
  own,
  @JsonValue('assisted')
  assisted,
  @JsonValue('dependent')
  dependent,
}

@freezed
class Profile with _$Profile {
  const factory Profile({
    required String id,
    required String userId,
    @Default(ProfileType.own) ProfileType profileType,
    required String displayName,
    DateTime? birthDate,
    String? color,
    String? emoji,
    String? parentUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
