part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class ProductDetailRequested extends ProductEvent {
  const ProductDetailRequested(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

class ProductsRequested extends ProductEvent {
  const ProductsRequested({this.tag});

  final String? tag;

  @override
  List<Object?> get props => [tag];
}

