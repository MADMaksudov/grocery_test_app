import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/models/product.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc() : super(const FavoritesState()) {
    on<FavoriteToggled>(_onFavoriteToggled);
    on<FavoritesLoaded>(_onFavoritesLoaded);
  }

  void _onFavoriteToggled(
    FavoriteToggled event,
    Emitter<FavoritesState> emit,
  ) {
    final currentFavorites = Set<int>.from(state.favoriteIds);
    if (currentFavorites.contains(event.product.id)) {
      currentFavorites.remove(event.product.id);
    } else {
      currentFavorites.add(event.product.id);
    }
    emit(FavoritesState(favoriteIds: currentFavorites));
  }

  void _onFavoritesLoaded(
    FavoritesLoaded event,
    Emitter<FavoritesState> emit,
  ) {
    emit(FavoritesState(favoriteIds: Set<int>.from(event.productIds)));
  }
}

