import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/styles/app_text_styles.dart';
import '../favorites/bloc/favorites_bloc.dart';
import '../shop/bloc/home_bloc.dart';
import '../shop/widgets/product_card.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        final homeData = homeState.homeData;
        final allProducts = [
          ...?homeData?.exclusive,
          ...?homeData?.best,
        ];

        return BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, favoritesState) {
            final favoriteProducts = favoritesState.getFavoriteProducts(allProducts);

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Text(
                        'Favourites',
                        style: AppTextStyles.headlineSmallBold,
                      ),
                      const Spacer(),
                      Text(
                        '${favoriteProducts.length} items',
                        style: AppTextStyles.bodyMediumSecondaryOpacity,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<HomeBloc>().add(const HomeDataRequested());
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: favoriteProducts.isEmpty
                        ? SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.6,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.favorite_border,
                                      size: 80,
                                      color: Colors.black.withOpacity(0.3),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'No favourites yet',
                                      style: AppTextStyles.emptyStateTitle,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : GridView.builder(
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            padding: const EdgeInsets.all(24),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              childAspectRatio: 0.75,
                            ),
                            itemCount: favoriteProducts.length,
                            itemBuilder: (context, index) {
                              return ProductCard(
                                product: favoriteProducts[index],
                                heroTagSuffix: '-favorite-$index',
                              );
                            },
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
  }
}
