import 'package:flutter/material.dart';

import '../../../core/styles/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.onTap,
  });

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        child: Row(
          children: [
            Text(
              title,
              style: AppTextStyles.titleMediumSemiBold,
            ),
            const Spacer(),
            GestureDetector(
              onTap: onTap,
              child: const Text(
                'See all',
                style: AppTextStyles.linkPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

