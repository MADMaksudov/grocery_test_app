import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/models/product.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartItemAdded>(_onCartItemAdded);
    on<CartItemRemoved>(_onCartItemRemoved);
    on<CartItemQuantityUpdated>(_onCartItemQuantityUpdated);
    on<CartCleared>(_onCartCleared);
  }

  void _onCartItemAdded(CartItemAdded event, Emitter<CartState> emit) {
    final currentItems = Map<int, CartItem>.from(state.items);
    if (currentItems.containsKey(event.product.id)) {
      final existingItem = currentItems[event.product.id]!;
      currentItems[event.product.id] = CartItem(
        product: existingItem.product,
        quantity: existingItem.quantity + 1,
      );
    } else {
      currentItems[event.product.id] = CartItem(
        product: event.product,
        quantity: 1,
      );
    }
    emit(CartState(items: currentItems));
  }

  void _onCartItemRemoved(CartItemRemoved event, Emitter<CartState> emit) {
    final currentItems = Map<int, CartItem>.from(state.items);
    currentItems.remove(event.productId);
    emit(CartState(items: currentItems));
  }

  void _onCartItemQuantityUpdated(
    CartItemQuantityUpdated event,
    Emitter<CartState> emit,
  ) {
    final currentItems = Map<int, CartItem>.from(state.items);
    if (event.quantity <= 0) {
      currentItems.remove(event.productId);
    } else {
      final existingItem = currentItems[event.productId];
      if (existingItem != null) {
        currentItems[event.productId] = CartItem(
          product: existingItem.product,
          quantity: event.quantity,
        );
      }
    }
    emit(CartState(items: currentItems));
  }

  void _onCartCleared(CartCleared event, Emitter<CartState> emit) {
    emit(const CartState());
  }
}

