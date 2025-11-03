// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movies_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoviesDto _$MoviesDtoFromJson(Map<String, dynamic> json) => MoviesDto(
      data: (json['items'] as List<dynamic>?)
          ?.map((e) => MovieDataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

MovieDataDto _$MovieDataDtoFromJson(Map<String, dynamic> json) => MovieDataDto(
      kinopoiskId: (json['kinopoiskId'] as num?)?.toInt(),
      nameOriginal: json['nameOriginal'] as String?,
      nameRu: json['nameRu'] as String?,
      nameEn: json['nameEn'] as String?,
      posterUrl: json['posterUrl'] as String?,
      type: json['type'] as String?,
    );
