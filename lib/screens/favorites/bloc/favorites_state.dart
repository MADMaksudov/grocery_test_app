part of 'favorites_bloc.dart';

class FavoritesState extends Equatable {
  const FavoritesState({this.favoriteIds = const {}});

  final Set<int> favoriteIds;

  bool isFavorite(int productId) => favoriteIds.contains(productId);

  List<Product> getFavoriteProducts(List<Product> allProducts) {
    return allProducts.where((p) => favoriteIds.contains(p.id)).toList();
  }

  @override
  List<Object> get props => [favoriteIds];
}

