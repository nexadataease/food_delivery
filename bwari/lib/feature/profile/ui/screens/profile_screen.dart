import 'package:bwari/core/constant/secure_storage_keys.dart';
import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/feature/cart/provider/cart_provider.dart';
import 'package:bwari/feature/orders/provider/orders_provider.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _soon(BuildContext context) => ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text('Coming soon')));

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out?'),
        content: const Text('You will need to log in again to order.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (ok != true) return;

    const storage = FlutterSecureStorage();
    await storage.delete(key: SecureStorageKeys.accessToken);
    await storage.delete(key: SecureStorageKeys.refreshToken);
    ref.read(cartProvider.notifier).clear();
    ref.read(ordersProvider.notifier).clear();

    if (!context.mounted) return;
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text('Profile', style: context.h2),
        const SizedBox(height: 20),
        Center(
          child: Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(
              color: AppColors.primaryTint,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_rounded,
                size: 44, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 8),
        // TODO: show the logged-in user's name and email from your API.
        Center(child: Text('My account', style: context.h4)),
        const SizedBox(height: 24),
        _Tile(
          icon: Icons.location_on_outlined,
          label: 'Saved addresses',
          onTap: () => _soon(context),
        ),
        _Tile(
          icon: Icons.credit_card_rounded,
          label: 'Payment methods',
          onTap: () => _soon(context),
        ),
        _Tile(
          icon: Icons.help_outline_rounded,
          label: 'Help & support',
          onTap: () => _soon(context),
        ),
        _Tile(
          icon: Icons.logout_rounded,
          label: 'Log out',
          color: AppColors.error,
          onTap: () => _logout(context, ref),
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 10),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color ?? AppColors.textSecondary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label,
                style: context.bodyMedium.copyWith(color: color)),
          ),
          Icon(Icons.chevron_right_rounded,
              color: color ?? AppColors.textMuted),
        ],
      ),
    );
  }
}