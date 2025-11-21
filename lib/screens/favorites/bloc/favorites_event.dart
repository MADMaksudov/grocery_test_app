part of 'favorites_bloc.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

class FavoriteToggled extends FavoritesEvent {
  const FavoriteToggled(this.product);

  final Product product;

  @override
  List<Object> get props => [product];
}

class FavoritesLoaded extends FavoritesEvent {
  const FavoritesLoaded(this.productIds);

  final List<int> productIds;

  @override
  List<Object> get props => [productIds];
}

