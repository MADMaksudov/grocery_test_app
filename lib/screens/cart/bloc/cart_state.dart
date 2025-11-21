part of 'cart_bloc.dart';

class CartItem extends Equatable {
  const CartItem({
    required this.product,
    required this.quantity,
  });

  final Product product;
  final int quantity;

  double get totalPrice => product.price * quantity;

  @override
  List<Object?> get props => [product, quantity];
}

class CartState extends Equatable {
  const CartState({this.items = const {}});

  final Map<int, CartItem> items;

  List<CartItem> get itemsList => items.values.toList();

  double get totalPrice {
    return items.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int get totalItems {
    return items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  @override
  List<Object?> get props => [items];
}

