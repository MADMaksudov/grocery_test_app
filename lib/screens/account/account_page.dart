import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/styles/app_text_styles.dart';
import '../auth/data/auth_repository.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Text('Account', style: AppTextStyles.headlineSmallBold),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await Future.delayed(const Duration(milliseconds: 300));
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    const SizedBox(height: 24),
                    _AccountItem(
                      icon: Icons.person_outline,
                      title: 'Profile',
                      onTap: () {},
                    ),
                    const SizedBox(height: 8),
                    _AccountItem(
                      icon: Icons.location_on_outlined,
                      title: 'Delivery Address',
                      onTap: () {},
                    ),
                    const SizedBox(height: 8),
                    _AccountItem(
                      icon: Icons.payment_outlined,
                      title: 'Payment Methods',
                      onTap: () {},
                    ),
                    const SizedBox(height: 8),
                    _AccountItem(
                      icon: Icons.history_outlined,
                      title: 'Order History',
                      onTap: () {},
                    ),
                    const SizedBox(height: 8),
                    _AccountItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      onTap: () {},
                    ),
                    const SizedBox(height: 24),
                    _AccountItem(
                      icon: Icons.logout,
                      title: 'Logout',
                      onTap: () async {
                        final authRepository = AuthRepository();
                        await authRepository.logout();
                        if (context.mounted) {
                          context.go('/auth');
                        }
                      },
                      textColor: Colors.red,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountItem extends StatelessWidget {
  const _AccountItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: textColor ?? const Color(0xFF4CAF6D)),
        title: Text(
          title,
          style: AppTextStyles.accountItem(textColor: textColor),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.black26),
        onTap: title == 'Logout' ? onTap : null,
      ),
    );
  }
}
