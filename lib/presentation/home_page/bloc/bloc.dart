import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labworks/presentation/home_page/bloc/state.dart';

import '../../../data/repositories/kinopoisk_repository.dart';
import 'events.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final KinopoiskRepository repo;

  HomeBloc(this.repo) : super(const HomeState()) {
    on<HomeLoadDataEvent>(_onLoadData);
  }

  Future<void> _onLoadData(HomeLoadDataEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(isLoading: true));

    final data = await repo.loadData(q: event.search);

    emit(state.copyWith(
      isLoading: false,
      data: data,
    ));
  }
}