import 'package:flutter/foundation.dart';

class LikeState {
  final List<String>? likedIds;

  const LikeState({this.likedIds});

  LikeState copyWith({
    List<String>? likedIds,
  }) {
    return LikeState(
      likedIds: likedIds ?? this.likedIds,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is LikeState &&
        listEquals(other.likedIds, likedIds);
  }

  @override
  int get hashCode => likedIds.hashCode;
}