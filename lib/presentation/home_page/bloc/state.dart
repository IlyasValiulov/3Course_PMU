import 'package:equatable/equatable.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';

class HomeState extends Equatable {
  final List<MovieData>? data;
  final bool isLoading;

  const HomeState({this.data, this.isLoading = false, });

  HomeState copyWith({
    List<MovieData>? data,
    bool? isLoading,
  }) =>
      HomeState(
        data: data ?? this.data,
        isLoading: isLoading ?? this.isLoading,
      );

  @override
  List<Object?> get props => [
    data,
    isLoading,
  ];
}