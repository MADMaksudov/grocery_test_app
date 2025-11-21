import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/styles/app_text_styles.dart';
import 'bloc/cart_bloc.dart';
import 'widgets/cart_item.dart';
import 'widgets/chechout_button.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final cartItems = state.itemsList;

        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Column(
                    children: [
                      // Header - "My Cart" centered
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            'My Cart',
                            style: AppTextStyles.headlineSmallBold,
                          ),
                        ),
                      ),
                      // Cart Items List
                      Container(height: 1, color: Color(0xffE2E2E2)),

                      Expanded(
                        child: cartItems.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart_outlined,
                                      size: 80,
                                      color: Colors.black.withOpacity(0.3),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Your cart is empty',
                                      style: AppTextStyles.emptyStateTitle,
                                    ),
                                  ],
                                ),
                              )
                            : ListView.separated(
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: BouncingScrollPhysics(),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 30,
                                ),
                                itemCount: cartItems.length,
                                separatorBuilder: (context, _) => Container(
                                  height: 1,
                                  color: Color(0xffE2E2E2),
                                  margin: EdgeInsets.symmetric(vertical: 30),
                                ),
                                itemBuilder: (context, index) {
                                  return CartItemWidget(
                                    cartItem: cartItems[index],
                                    onQuantityChanged: (newQuantity) {
                                      context.read<CartBloc>().add(
                                        CartItemQuantityUpdated(
                                          productId:
                                              cartItems[index].product.id,
                                          quantity: newQuantity,
                                        ),
                                      );
                                    },
                                    onRemove: () {
                                      context.read<CartBloc>().add(
                                        CartItemRemoved(
                                          cartItems[index].product.id,
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),

                      // Checkout Button with Total
                    ],
                  ),
                ),
                if (cartItems.isNotEmpty)
                  Positioned(
                    bottom: 10,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: CheckoutButton(total: state.totalPrice),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
