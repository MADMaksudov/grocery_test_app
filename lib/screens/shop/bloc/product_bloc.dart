import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/data/home_repository.dart';
import '../../shared/models/product.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({required HomeRepository homeRepository})
      : _homeRepository = homeRepository,
        super(const ProductState()) {
    on<ProductDetailRequested>(_onProductDetailRequested);
    on<ProductsRequested>(_onProductsRequested);
  }

  final HomeRepository _homeRepository;

  Future<void> _onProductDetailRequested(
    ProductDetailRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductState(status: ProductStatus.loading, product: state.product, products: state.products, errorMessage: state.errorMessage));
    try {
      final product = await _homeRepository.getProductDetail(event.productId);
      emit(ProductState(
        status: ProductStatus.success,
        product: product,
        products: state.products,
        errorMessage: state.errorMessage,
      ));
    } catch (error) {
      emit(ProductState(
        status: ProductStatus.failure,
        errorMessage: error.toString(),
        product: state.product,
        products: state.products,
      ));
    }
  }

  Future<void> _onProductsRequested(
    ProductsRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductState(status: ProductStatus.loading, product: state.product, products: state.products, errorMessage: state.errorMessage));
    try {
      final products = await _homeRepository.getProducts(tag: event.tag);
      emit(ProductState(
        status: ProductStatus.success,
        products: products,
        product: state.product,
        errorMessage: state.errorMessage,
      ));
    } catch (error) {
      emit(ProductState(
        status: ProductStatus.failure,
        errorMessage: error.toString(),
        product: state.product,
        products: state.products,
      ));
    }
  }
}

