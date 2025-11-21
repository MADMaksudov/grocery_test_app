import 'package:flutter/material.dart';

import '../../../../core/styles/app_text_styles.dart';

class CheckoutButton extends StatelessWidget {
  const CheckoutButton({super.key, required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 67,
      decoration: BoxDecoration(
        color: const Color(0xFF4CAF6D),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Button Content
          Center(
            child: Text(
              'Go to Checkout',
              style: AppTextStyles.cartCheckOutButton,
            ),
          ),
          // Total Price on the right
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF45A05A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
