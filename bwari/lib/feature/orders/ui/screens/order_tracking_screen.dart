import 'dart:async';

import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/orders/provider/orders_provider.dart';
import 'package:bwari/shared/widgets/app_button.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/responsive_auth_frame.dart';
import 'package:bwari/shared/widgets/summary_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OrderTrackingScreen extends ConsumerStatefulWidget {
  const OrderTrackingScreen({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<OrderTrackingScreen> createState() =>
      _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends ConsumerState<OrderTrackingScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // DEMO: refresh every second so the simulated status advances.
    // With a real backend, listen to a stream / poll / use push instead.
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = ref
        .watch(ordersProvider)
        .where((o) => o.id == widget.orderId)
        .firstOrNull;

    if (order == null) {
      return const Scaffold(body: Center(child: Text('Order not found')));
    }

    final status = order.status;

    return ResponsiveAuthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.go(AppRoutes.home),
          ),
          title: Text('Order #${order.id}'),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(status.label, style: context.h3),
                  const SizedBox(height: 4),
                  Text(status.subtitle, style: context.bodySmall),
                  const SizedBox(height: 20),
                  for (final s in OrderStatus.values)
                    _Step(
                      label: s.label,
                      done: s.index <= status.index,
                      current:
                          s == status && status != OrderStatus.delivered,
                      isLast: s == OrderStatus.values.last,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.restaurantName,
                      style: context.bodyMedium
                          .copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  for (final l in order.lines)
                    SummaryRow(
                      label: '${l.qty} × ${l.item.name}',
                      value: naira(l.item.price * l.qty),
                    ),
                  const Divider(height: 20),
                  SummaryRow(label: 'Total', value: naira(order.total), bold: true),
                  const SizedBox(height: 8),
                  Text('Deliver to', style: context.caption),
                  Text(order.address, style: context.body),
                  const SizedBox(height: 8),
                  Text('Payment', style: context.caption),
                  Text(order.method.label, style: context.body),
                ],
              ),
            ),
            if (status == OrderStatus.delivered) ...[
              const SizedBox(height: 20),
              AppButton(
                label: 'Back to home',
                onPressed: () => context.go(AppRoutes.home),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.label,
    required this.done,
    required this.current,
    required this.isLast,
  });

  final String label;
  final bool done;
  final bool current;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = current
        ? AppColors.primary
        : done
            ? AppColors.success
            : Colors.grey.shade300;

    return SizedBox(
      height: isLast ? 28 : 56,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: done && !current
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, color: color)),
            ],
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: context.bodyMedium.copyWith(
              color: done ? AppColors.textPrimary : AppColors.textMuted,
              fontWeight: current ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}