import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/styles/app_text_styles.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../../favorites/bloc/favorites_bloc.dart';
import '../../shared/models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.heroTagSuffix,
  });

  final Product product;
  final String? heroTagSuffix;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        final isInCart = cartState.items.containsKey(product.id);

        return BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, favoritesState) {
            final isFavorite = favoritesState.isFavorite(product.id);

            return GestureDetector(
          onTap: () {
            // Use /home/product to ensure access to parent blocs
            context.push('/home/product', extra: product);
          },
          child: Container(
            width: 170,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              // boxShadow: const [
              //   BoxShadow(
              //     color: Color(0x14000000),
              //     blurRadius: 16,
              //     offset: Offset(0, 8),
              //   ),
              // ],
              border: Border.all(
                color: Color(0xffE2E2E2),
              )
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: product.displayImage.isEmpty
                          ? Container(
                              height: 90,
                              color: Colors.grey[300],
                              child: const Icon(Icons.image_not_supported),
                            )
                          : CachedNetworkImage(
                              imageUrl: product.displayImage,
                              height: 120,
                              width: double.infinity,
                              // fit: BoxFit.cover,
                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  height: 90,
                                  width: double.infinity,
                                  color: Colors.white,
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                height: 90,
                                color: Colors.grey[300],
                                child: const Icon(Icons.image_not_supported),
                              ),
                            ),
                    ),
                    if (product.hasDiscount)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                            style: AppTextStyles.discountBadge,
                          ),
                        ),
                      ),
                    // Favorite icon
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          context
                              .read<FavoritesBloc>()
                              .add(FavoriteToggled(product));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: isFavorite ? Colors.red : Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  style: AppTextStyles.productCardTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  product.displayUnit,
                  style: AppTextStyles.productCardUnit,
                ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (product.hasDiscount && product.regularPrice != null)
                            Text(
                              '\$${product.regularPrice!.toStringAsFixed(2)}',
                              // style: AppTextStyles.productCardPrice,
                            ),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: AppTextStyles.productCardPrice,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (!isInCart) {
                          context.read<CartBloc>().add(CartItemAdded(product));
                        }
                      },
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          // gradient: LinearGradient(
                          //   colors: isInCart
                          //       ? [const Color(0xFF4CAF6D), const Color(0xFF45A05A)]
                          //       : [const Color(0xFF4CAF6D), const Color(0xFF45A05A)],
                          //   begin: Alignment.topLeft,
                          //   end: Alignment.bottomRight,
                          // ),
                          color: Color(0xff53B175),
                          borderRadius: BorderRadius.circular(12),
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: const Color(0xFF4CAF6D).withOpacity(0.3),
                          //     blurRadius: 8,
                          //     offset: const Offset(0, 4),
                          //   ),
                          // ],
                        ),
                        child: Icon(
                          isInCart ? Icons.check : Icons.add,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
          },
        );
      },
    );
  }
}
