import 'package:flutter_bloc/flutter_bloc.dart';
import 'like_database.dart';
import 'like_event.dart';
import 'like_state.dart';

class LikeBloc extends Bloc<LikeEvent, LikeState> {
  final LikeDatabase _database = LikeDatabase();

  LikeBloc() : super(const LikeState(likedIds: [])) {
    on<ChangeLikeEvent>(_onChangeLike);
    on<LoadLikesEvent>(_onLoadLikes);
  }

  Future<void> _onLoadLikes(LoadLikesEvent event, Emitter<LikeState> emit) async {
    try {
      final likedIds = await _database.getAllLikeIds();
      emit(state.copyWith(likedIds: likedIds));
    } catch (e) {
      emit(state.copyWith(likedIds: []));
    }
  }

  Future<void> _onChangeLike(ChangeLikeEvent event, Emitter<LikeState> emit) async {
    try {
      final currentLikedIds = state.likedIds ?? [];
      final isCurrentlyLiked = currentLikedIds.contains(event.id);

      if (isCurrentlyLiked) {
        await _database.deleteLike(event.id);
      } else {
        await _database.insertLike(event.id);
      }

      final updatedLikedIds = await _database.getAllLikeIds();
      emit(state.copyWith(likedIds: updatedLikedIds));
    } catch (e) {
      emit(state.copyWith(likedIds: []));
    }
  }

  @override
  Future<void> close() {
    _database.close();
    return super.close();
  }
}