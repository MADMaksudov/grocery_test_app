import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/home_bloc.dart';
import 'widgets/categories_section.dart';
import 'widgets/header_section.dart';
import 'widgets/horizontal_product_list.dart';
import 'widgets/image_slider.dart';
import 'widgets/section_header.dart';

class ShopTab extends StatelessWidget {
  const ShopTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state.status == HomeStatus.loading || state.homeData == null) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == HomeStatus.failure && state.homeData == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${state.errorMessage}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(const HomeDataRequested());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final homeData = state.homeData;

        if (homeData == null) {
          return const SizedBox.shrink();
        }

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            const SliverPadding(padding: EdgeInsets.only(bottom: 24)),

            const SliverToBoxAdapter(child: HeaderSection()),
            if (homeData.slider.isNotEmpty)
              SliverToBoxAdapter(child: ImageSlider(images: homeData.slider)),
            SectionHeader(title: 'Exclusive Offer', onTap: () {}),
            HorizontalProductList(products: homeData.exclusive),
            SectionHeader(title: 'Best Selling', onTap: () {}),
            HorizontalProductList(products: homeData.best),
            CategoriesSection(categories: homeData.categories),
            const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
          ],
        );
      },
    );
  }
}
