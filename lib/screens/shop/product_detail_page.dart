import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/styles/app_text_styles.dart';
import '../cart/bloc/cart_bloc.dart';
import '../favorites/bloc/favorites_bloc.dart';
import '../shared/models/product.dart';
import 'bloc/product_bloc.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  static const routePath = '/product';

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final PageController _imagePageController = PageController();

  @override
  void initState() {
    super.initState();
    // Delay the product detail request to avoid blocking the UI
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ProductBloc>().add(
          ProductDetailRequested(widget.product.id),
        );
      }
    });
  }

  @override
  void dispose() {
    _imagePageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initialProduct = widget.product;

    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, productState) {
        final product = productState.product ?? initialProduct;
        final isLoading = productState.status == ProductStatus.loading;
        final images = product.images ?? [product.displayImage];
        final displayImages = images.where((img) => img.isNotEmpty).toList();
        if (displayImages.isEmpty) {
          displayImages.add(product.displayImage);
        }

        return BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            final isInCart = cartState.items.containsKey(product.id);
            final cartItem = cartState.items[product.id];
            final cartQuantity = cartItem?.quantity ?? 0;

            return BlocBuilder<FavoritesBloc, FavoritesState>(
              builder: (context, favoritesState) {
                final isFavorite = favoritesState.isFavorite(product.id);

                return Scaffold(
                  body: SafeArea(
                    child: Column(
                      children: [
                        // Header with back button
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: Icon(
                                  Icons.share_outlined,
                                  color: Colors.grey[700],
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                        // Product Image with slider
                        if (displayImages.length > 1)
                          SizedBox(
                            height: 280,
                            child: Stack(
                              children: [
                                PageView.builder(
                                  controller: _imagePageController,
                                  itemCount: displayImages.length,
                                  itemBuilder: (context, index) {
                                    return CachedNetworkImage(
                                      imageUrl: displayImages[index],
                                      // fit: BoxFit.cover,
                                      width: double.infinity,
                                      placeholder: (context, url) =>
                                          Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 280,
                                              width: double.infinity,
                                              color: Colors.white,
                                            ),
                                          ),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                            height: 280,
                                            color: Colors.grey[300],
                                            child: const Icon(
                                              Icons.image_not_supported,
                                            ),
                                          ),
                                    );
                                  },
                                ),
                                Positioned(
                                  bottom: 16,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: SmoothPageIndicator(
                                      controller: _imagePageController,
                                      count: displayImages.length,
                                      effect: const ExpandingDotsEffect(
                                        activeDotColor: Color(0xFF4CAF6D),
                                        dotColor: Colors.grey,
                                        dotHeight: 8,
                                        dotWidth: 8,
                                        expansionFactor: 3,
                                        spacing: 6,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          CachedNetworkImage(
                            imageUrl: product.displayImage,
                            height: 280,
                            width: double.infinity,
                            // fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                height: 280,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              height: 280,
                              color: Colors.grey[300],
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        // Content
                        Expanded(
                          child: ListView(
                            padding: const EdgeInsets.all(24),
                            children: [
                              if (isLoading)
                                const Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              else ...[
                                // Product Name and Favorite
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            style:
                                                AppTextStyles.headlineSmallBold,
                                          ),
                                          if (product.shortDescription !=
                                                  null &&
                                              product
                                                  .shortDescription!
                                                  .isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            Text(
                                              product.shortDescription!,
                                              style: AppTextStyles
                                                  .bodyMediumSecondary,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isFavorite
                                            ? Colors.red
                                            : Colors.grey[700],
                                      ),
                                      onPressed: () {
                                        final favoritesBloc = context
                                            .read<FavoritesBloc>();
                                        favoritesBloc.add(
                                          FavoriteToggled(product),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                // Quantity and Price Row
                                Row(
                                  children: [
                                    // Quantity controls (only if in cart) with animation
                                    AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      transitionBuilder: (child, animation) {
                                        return FadeTransition(
                                          opacity: animation,
                                          child: SizeTransition(
                                            sizeFactor: animation,
                                            axisAlignment: -1.0,
                                            child: child,
                                          ),
                                        );
                                      },
                                      child: isInCart
                                          ? Container(
                                              key: const ValueKey('quantity'),
                                              decoration: BoxDecoration(
                                                // color: constius.circular(16),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    icon: const Icon(
                                                      Icons.remove,
                                                    ),
                                                    onPressed: () {
                                                      if (cartQuantity > 1) {
                                                        context.read<CartBloc>().add(
                                                          CartItemQuantityUpdated(
                                                            productId:
                                                                product.id,
                                                            quantity:
                                                                cartQuantity -
                                                                1,
                                                          ),
                                                        );
                                                      } else {
                                                        context
                                                            .read<CartBloc>()
                                                            .add(
                                                              CartItemRemoved(
                                                                product.id,
                                                              ),
                                                            );
                                                      }
                                                    },
                                                  ),
                                                  Container(
                                                    height: 45,
                                                    width: 45,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Color(
                                                          0xffE2E2E2,
                                                        ),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    alignment: Alignment.center,
                                                    child: Text(
                                                      '$cartQuantity',
                                                      style: AppTextStyles
                                                          .titleLargeBold,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: const Icon(
                                                      Icons.add,
                                                      color: Color(0xff53B175),
                                                    ),
                                                    onPressed: () {
                                                      context.read<CartBloc>().add(
                                                        CartItemQuantityUpdated(
                                                          productId: product.id,
                                                          quantity:
                                                              cartQuantity + 1,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            )
                                          : const SizedBox.shrink(
                                              key: ValueKey('empty'),
                                            ),
                                    ),
                                    const Spacer(),
                                    // Price
                                    Text(
                                      '\$${product.price.toStringAsFixed(2)}',
                                      style: AppTextStyles.productDetailPrice,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                // Product Detail Section
                                if (product.displayDescription.isNotEmpty) ...[
                                  _ExpandableTile(
                                    title: 'Product Detail',
                                    description: product.displayDescription,
                                  ),
                                  if (product.nutritions != null &&
                                      product.nutritions!.isNotEmpty) ...[
                                    const SizedBox(height: 16),
                                    Container(
                                      height: 1,
                                      color: const Color(0xFFE2E2E2),
                                    ),
                                    const SizedBox(height: 16),
                                  ],
                                ],
                                // Nutritions Section
                                if (product.nutritions != null &&
                                    product.nutritions!.isNotEmpty)
                                  _NutritionTile(
                                    nutritions: product.nutritions!,
                                  ),
                                if (product.nutritions != null &&
                                    product.nutritions!.isNotEmpty)
                                  const SizedBox(height: 100),
                              ],
                            ],
                          ),
                        ),
                        // Fixed bottom button with animation
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SizeTransition(
                                sizeFactor: animation,
                                axisAlignment: -1.0,
                                child: child,
                              ),
                            );
                          },
                          child: isInCart
                              ? Container(
                                  key: const ValueKey('remove'),
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, -2),
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        context.read<CartBloc>().add(
                                          CartItemRemoved(product.id),
                                        );
                                      },
                                      child: const Text(
                                        'Remove from Cart',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : Container(
                                  key: const ValueKey('add'),
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, -2),
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFF4CAF6D,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        context.read<CartBloc>().add(
                                          CartItemAdded(product),
                                        );
                                      },
                                      child: const Text(
                                        'Add To Basket',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _ExpandableTile extends StatefulWidget {
  const _ExpandableTile({required this.title, required this.description});

  final String title;
  final String description;

  @override
  State<_ExpandableTile> createState() => _ExpandableTileState();
}

class _ExpandableTileState extends State<_ExpandableTile> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(widget.title, style: AppTextStyles.titleMediumSemiBold),
                const Spacer(),
                Icon(_expanded ? Icons.expand_less : Icons.expand_more),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  widget.description,
                  style: AppTextStyles.bodyMediumSecondary,
                ),
              ),
              crossFadeState: _expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 250),
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionTile extends StatefulWidget {
  const _NutritionTile({required this.nutritions});

  final List<Nutrition> nutritions;

  @override
  State<_NutritionTile> createState() => _NutritionTileState();
}

class _NutritionTileState extends State<_NutritionTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Nutritions', style: AppTextStyles.titleMediumSemiBold),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('100gr', style: AppTextStyles.bodySmall),
                      const SizedBox(width: 4),
                      Icon(
                        _expanded ? Icons.expand_less : Icons.expand_more,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(height: 1, color: Colors.blue.withOpacity(0.3)),
                  const SizedBox(height: 12),
                  Column(
                    children: widget.nutritions.map((nutrition) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              nutrition.name,
                              style: AppTextStyles.bodyMediumSecondary,
                            ),
                            Text(
                              nutrition.value,
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              crossFadeState: _expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 250),
            ),
          ],
        ),
      ),
    );
  }
}
