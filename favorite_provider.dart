import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() {
    // TODO: implement build
    return {};
  }

  void toggleFavorite(int productId) {
    final favorites = {...state};
    if (favorites.contains(productId)) {
      favorites.remove(productId);
    } else {
      favorites.add(productId);
    }

    state = favorites;
  }

  bool isFavorite(int productId) {
    return state.contains(productId);
  }
}

final favoriteProvider = NotifierProvider<FavoriteNotifier, Set<int>>(
  FavoriteNotifier.new,
);
