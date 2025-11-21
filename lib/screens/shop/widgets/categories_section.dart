import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/styles/app_text_styles.dart';
import '../../shared/models/category.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({
    super.key,
    required this.categories,
  });

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

            
            child: Row(
              children: [
                Text(
                  'Categories',
                  style: AppTextStyles.titleMediumSemiBold,
                ),
                const Spacer(),
                const Text(
                  'See all',
                  style: AppTextStyles.linkPrimary,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 105,
            child: categories.isEmpty
                ? const Center(child: Text('No categories available'))
                : ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      if (index >= categories.length) {
                        return const SizedBox.shrink();
                      }
                      final category = categories[index];
                      // Generate different light colors for each card
                      final lightColor = _getLightColor(index, category.colorValue);
                      return Container(
                        width: 250,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: lightColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            // Category image on the left
                            if (category.icon.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl: category.icon,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white.withOpacity(0.5),
                                    ),
                                    child: Icon(
                                      Icons.local_grocery_store,
                                      color: category.colorValue.withOpacity(0.6),
                                      size: 24,
                                    ),
                                  ),
                                ),
                              )
                            else
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white.withOpacity(0.5),
                                ),
                                child: Icon(
                                  Icons.local_grocery_store,
                                  color: category.colorValue.withOpacity(0.6),
                                  size: 24,
                                ),
                              ),
                            const SizedBox(width: 12),
                            // Category name
                            Expanded(
                              child: Text(
                                category.name,
                                style: AppTextStyles.titleMediumSemiBold,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, _) => const SizedBox(width: 12),
                    itemCount: categories.length,
                  ),
          ),
        ],
      ),
    );
  }

  // Generate different light colors for each category card
  Color _getLightColor(int index, Color baseColor) {
    // Create a list of light color variations
    final lightColors = [
      const Color(0xFFFFF4E6), // Light peach
      const Color(0xFFE8F5E9), // Light green
      const Color(0xFFE3F2FD), // Light blue
      const Color(0xFFF3E5F5), // Light purple
      const Color(0xFFFFE0B2), // Light orange
      const Color(0xFFE0F2F1), // Light teal
      const Color(0xFFFFEBEE), // Light pink
      const Color(0xFFF1F8E9), // Light lime
      const Color(0xFFE8EAF6), // Light indigo
      const Color(0xFFFFF9C4), // Light yellow
    ];
    
    // Use index to cycle through colors, but also blend with category's base color
    final selectedColor = lightColors[index % lightColors.length];
    
    // Blend the selected light color with the category's color (20% category color, 80% light color)
    return Color.lerp(selectedColor, baseColor.withOpacity(0.3), 0.2) ?? selectedColor;
  }
}
