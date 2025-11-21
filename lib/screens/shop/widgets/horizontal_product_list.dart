import 'package:flutter/material.dart';

import '../../shared/models/product.dart';
import 'product_card.dart';

class HorizontalProductList extends StatelessWidget {
  const HorizontalProductList({
    super.key,
    required this.products,
  });

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    // Return empty widget if products list is empty
    if (products.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 260,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            if (index >= products.length) {
              return const SizedBox.shrink();
            }
            final product = products[index];
            return ProductCard(
              product: product,
              heroTagSuffix: '-list-$index',
            );
          },
          separatorBuilder: (context, _) => const SizedBox(width: 16),
          itemCount: products.length,
        ),
      ),
    );
  }
}
