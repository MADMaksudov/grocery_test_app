import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/styles/app_text_styles.dart';
import '../shop/bloc/home_bloc.dart';
import '../shared/models/category.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find Products',
                    style: AppTextStyles.headlineSmallBold,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search Store',
                      hintStyle: AppTextStyles.searchHint,
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF4CAF6D)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: const Color(0xFF4CAF6D).withOpacity(0.2)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFF4CAF6D), width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        context.read<HomeBloc>().add(const HomeDataRequested());
                        await Future.delayed(const Duration(milliseconds: 500));
                      },
                      child: _buildContent(context, state),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, HomeState state) {
    if (state.status == HomeStatus.loading && state.homeData == null) {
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

    final categories = state.homeData?.categories ?? [];
    if (categories.isEmpty) {
      return const Center(child: Text('No categories found'));
    }

    return GridView.builder(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];
        return _ExploreCard(category: category);
      },
    );
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: category.colorValue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (category.icon.isNotEmpty)
            ClipOval(
              child: CachedNetworkImage(
                imageUrl: category.icon,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.local_grocery_store,
                    color: category.colorValue.withOpacity(0.8),
                  ),
                ),
              ),
            )
          else
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.local_grocery_store,
                color: category.colorValue.withOpacity(0.8),
              ),
            ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              category.name,
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMediumSemiBold,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
