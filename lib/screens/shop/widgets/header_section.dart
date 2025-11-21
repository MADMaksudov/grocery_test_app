import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/styles/app_text_styles.dart';

class HeaderSection extends StatefulWidget {
  const HeaderSection({super.key});

  @override
  State<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<HeaderSection> {
  // final _searchFocusNode = FocusNode();

  // @override
  // void dispose() {
  //   _searchFocusNode.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Unfocus search bar when tapping outside
        // _searchFocusNode.unfocus();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            // Logo at the top
            // Center(
            //   child: SvgPicture.asset(
            //     'assets/logo.svg',
            //     width: 60,
            //     height: 60,
            //     placeholderBuilder: (context) => const Icon(
            //       Icons.local_florist,
            //       size: 60,
            //       color: Color(0xFF4CAF6D),
            //     ),
            //   ),
            // ),
            // S
            const SizedBox(height: 12),
            // City name centered
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on, color: Color(0xFF4CAF6D), size: 20),
                  const SizedBox(width: 6),
                  Text(
                    'Dhaka, Banassre',
                    style: AppTextStyles.locationText,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              // focusNode: _searchFocusNode,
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
            const SizedBox(height: 18),
            // const HeroCard(),
          ],
        ),
      ),
    );
  }
}

class HeroCard extends StatelessWidget {
  const HeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFFB8E6D1), Color(0xFF4CAF6D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Fresh Vegetables',
                  style: AppTextStyles.heroTitle,
                ),
                const SizedBox(height: 4),
                Text(
                  'Get Up To 40% OFF',
                  style: AppTextStyles.heroSubtitle,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1437750769465-301382cdf094?auto=format&fit=crop&w=500&q=60',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: 120,
                  height: 120,
                  color: Colors.white,
                ),
              ),
              errorWidget: (context, url, error) => Container(
                width: 120,
                height: 120,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
