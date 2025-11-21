part of 'product_bloc.dart';

enum ProductStatus { initial, loading, success, failure }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.product,
    this.products,
    this.errorMessage,
  });

  final ProductStatus status;
  final Product? product;
  final List<Product>? products;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, product, products, errorMessage];
}

