import 'package:pmu_labworks/domain/models/movie_data.dart';

abstract class ApiInterface {
  Future<List<MovieData>?> loadData();
}
