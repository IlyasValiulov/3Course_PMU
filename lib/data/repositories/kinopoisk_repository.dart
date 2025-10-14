import 'package:dio/dio.dart';
import 'package:pmu_labworks/data/dtos/movies_dto.dart';
import 'package:pmu_labworks/data/mappers/movie_mapper.dart';
import 'package:pmu_labworks/data/repositories/api_interface.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../domain/models/movie_data.dart';
import '../../properties.dart';

class KinopoiskRepository extends ApiInterface{
  static final Dio _dio = Dio()
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
    ));

  static const String _baseUrl = 'https://kinopoiskapiunofficial.tech';
  static const String apiKey = Properties.apiKey;

  @override
  Future<List<MovieData>?> loadData({String? q}) async {
    try {
      const String url = '$_baseUrl/api/v2.2/films';

      final Response<dynamic> response = await _dio.get<Map<dynamic, dynamic>>(
        url,
        queryParameters: q != null ? {'keyword': q} : null,
        options: Options(
          headers: {
            'X-API-KEY': apiKey,
          },
        )
      );

      final MoviesDto dto = MoviesDto.fromJson(response.data as Map<String, dynamic>);
      final List<MovieData>? data = dto.data?.map((e) => e.toDomain()).toList();
      return data;
    } on DioException catch (e) {
      return null;
    }
  }
}