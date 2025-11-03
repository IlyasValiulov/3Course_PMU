import 'package:json_annotation/json_annotation.dart';

part 'movies_dto.g.dart';

@JsonSerializable(createToJson: false)
class MoviesDto {
  @JsonKey(name: "items")
  final List<MovieDataDto>? data;

  const MoviesDto({this.data});

  factory MoviesDto.fromJson(Map<String, dynamic> json) =>
      _$MoviesDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class MovieDataDto {
  final int? kinopoiskId;
  final String? nameOriginal;
  final String? nameRu;
  final String? nameEn;
  final String? posterUrl;
  final String? type;

  const MovieDataDto({
    this.kinopoiskId,
    this.nameOriginal,
    this.nameRu,
    this.nameEn,
    this.posterUrl,
    this.type,
  });

  factory MovieDataDto.fromJson(Map<String, dynamic> json) =>
      _$MovieDataDtoFromJson(json);
}
