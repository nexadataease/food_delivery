import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/cart/provider/cart_provider.dart';
import 'package:bwari/feature/food/data/food_models.dart';
import 'package:bwari/feature/food/data/mock_food_data.dart';
import 'package:bwari/shared/widgets/app_button.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/emoji_tile.dart';
import 'package:bwari/shared/widgets/qty_stepper.dart';
import 'package:bwari/shared/widgets/responsive_auth_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RestaurantScreen extends ConsumerWidget {
  const RestaurantScreen({super.key, required this.restaurantId});

  final String restaurantId;

  Future<void> _add(
    BuildContext context,
    WidgetRef ref,
    Restaurant r,
    MenuItem item,
  ) async {
    final cart = ref.read(cartProvider);
    final switching = cart.count > 0 && cart.restaurant?.id != r.id;

    if (switching) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Start a new cart?'),
          content: Text(
            'Your cart has items from ${cart.restaurant!.name}. '
            'Adding this will clear it.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Start new cart'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    ref.read(cartProvider.notifier).add(r, item);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = mockRestaurants.where((e) => e.id == restaurantId).firstOrNull;
    if (r == null) {
      return const Scaffold(body: Center(child: Text('Restaurant not found')));
    }

    final cart = ref.watch(cartProvider);
    final inThisCart = cart.restaurant?.id == r.id && cart.count > 0;

    return ResponsiveAuthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => context.canPop()
                      ? context.pop()
                      : context.go(AppRoutes.home),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
              Center(child: EmojiTile(emoji: r.emoji, size: 96)),
              const SizedBox(height: 16),
              Center(child: Text(r.name, style: context.h2)),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  '${r.category}  •  ★ ${r.rating}  •  ${r.etaMin} min  •  '
                  'Delivery ${naira(r.deliveryFee)}',
                  style: context.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              Text('Menu', style: context.h4),
              const SizedBox(height: 12),
              for (final item in r.menu)
                AppCard(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      EmojiTile(emoji: item.emoji, size: 64),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name,
                                style: context.bodyMedium
                                    .copyWith(fontWeight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text(item.description, style: context.caption),
                            const SizedBox(height: 6),
                            Text(naira(item.price), style: context.bodyMedium),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      QtyStepper(
                        qty: inThisCart ? cart.qtyOf(item.id) : 0,
                        onAdd: () => _add(context, ref, r, item),
                        onRemove: () =>
                            ref.read(cartProvider.notifier).remove(item),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        bottomNavigationBar: inThisCart
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: AppButton(
                    label:
                        'View cart · ${cart.count} item${cart.count == 1 ? '' : 's'} · ${naira(cart.subtotal)}',
                    onPressed: () => context.go(AppRoutes.cart),
                  ),
                ),
              )
            : null,
      ),
    );
  }
}