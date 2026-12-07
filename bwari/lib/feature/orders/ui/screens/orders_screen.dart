import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/orders/provider/orders_provider.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  Color _statusColor(OrderStatus s) => switch (s) {
        OrderStatus.delivered => AppColors.success,
        OrderStatus.onTheWay => AppColors.primary,
        _ => AppColors.warning,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);

    if (orders.isEmpty) {
      return EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No orders yet',
        subtitle: 'Your orders will show up here.',
        actionLabel: 'Order now',
        onAction: () => context.go(AppRoutes.home),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text('Your orders', style: context.h2),
        const SizedBox(height: 16),
        for (final o in orders)
          AppCard(
            margin: const EdgeInsets.only(bottom: 12),
            onTap: () => context.push(AppRoutes.trackingPath(o.id)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(o.restaurantName,
                          style: context.bodyMedium
                              .copyWith(fontWeight: FontWeight.w700)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _statusColor(o.status).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        o.status.label,
                        style: context.caption
                            .copyWith(color: _statusColor(o.status)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '#${o.id} • ${o.itemCount} item${o.itemCount == 1 ? '' : 's'} • ${naira(o.total)}',
                  style: context.bodySmall,
                ),
                const SizedBox(height: 2),
                Text(DateFormat('d MMM, h:mm a').format(o.createdAt),
                    style: context.caption),
              ],
            ),
          ),
      ],
    );
  }
}