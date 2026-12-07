import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/cart/provider/cart_provider.dart';
import 'package:bwari/shared/widgets/app_button.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/emoji_tile.dart';
import 'package:bwari/shared/widgets/empty_state.dart';
import 'package:bwari/shared/widgets/qty_stepper.dart';
import 'package:bwari/shared/widgets/summary_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);

    if (cart.lines.isEmpty) {
      return EmptyState(
        icon: Icons.shopping_bag_outlined,
        title: 'Your cart is empty',
        subtitle: 'Add something tasty from a restaurant near you.',
        actionLabel: 'Browse restaurants',
        onAction: () => context.go(AppRoutes.home),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text('Your cart', style: context.h2),
        const SizedBox(height: 4),
        Text('From ${cart.restaurant!.name}', style: context.bodySmall),
        const SizedBox(height: 16),
        for (final line in cart.lines)
          AppCard(
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                EmojiTile(emoji: line.item.emoji, size: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(line.item.name, style: context.bodyMedium),
                      const SizedBox(height: 4),
                      Text(naira(line.item.price * line.qty),
                          style: context.bodySmall),
                    ],
                  ),
                ),
                QtyStepper(
                  qty: line.qty,
                  onAdd: () => notifier.add(cart.restaurant!, line.item),
                  onRemove: () => notifier.remove(line.item),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            children: [
              SummaryRow(label: 'Subtotal', value: naira(cart.subtotal)),
              SummaryRow(label: 'Delivery fee', value: naira(cart.deliveryFee)),
              const Divider(height: 20),
              SummaryRow(label: 'Total', value: naira(cart.total), bold: true),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AppButton(
          label: 'Checkout',
          onPressed: () => context.push(AppRoutes.checkout),
        ),
      ],
    );
  }
}