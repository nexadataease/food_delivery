import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/cart/provider/cart_provider.dart';
import 'package:bwari/feature/orders/provider/orders_provider.dart';
import 'package:bwari/shared/widgets/app_button.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/app_text_field.dart';
import 'package:bwari/shared/widgets/empty_state.dart';
import 'package:bwari/shared/widgets/responsive_auth_frame.dart';
import 'package:bwari/shared/widgets/summary_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _address = TextEditingController();
  PaymentMethod _method = PaymentMethod.card;
  bool _busy = false;

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);

    // TODO: for card/transfer, start payment here (Paystack / Flutterwave),
    // then create the order on your backend only after payment succeeds.
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    final cart = ref.read(cartProvider);
    final order = ref.read(ordersProvider.notifier).place(
          restaurantName: cart.restaurant!.name,
          lines: cart.lines,
          total: cart.total,
          address: _address.text.trim(),
          method: _method,
        );
    ref.read(cartProvider.notifier).clear();
    context.go(AppRoutes.trackingPath(order.id));
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);

    if (cart.lines.isEmpty) {
      return ResponsiveAuthFrame(
        child: Scaffold(
          appBar: AppBar(),
          body: EmptyState(
            icon: Icons.shopping_bag_outlined,
            title: 'Nothing to check out',
            subtitle: 'Your cart is empty.',
            actionLabel: 'Back to home',
            onAction: () => context.go(AppRoutes.home),
          ),
        ),
      );
    }

    const icons = {
      PaymentMethod.card: Icons.credit_card_rounded,
      PaymentMethod.transfer: Icons.account_balance_rounded,
      PaymentMethod.cash: Icons.payments_outlined,
    };

    return ResponsiveAuthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text('Checkout'),
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    controller: _address,
                    label: 'Delivery address',
                    hint: 'House number, street, landmark',
                    prefixIcon: Icons.location_on_outlined,
                    keyboardType: TextInputType.streetAddress,
                    textInputAction: TextInputAction.done,
                    validator: (v) => (v == null || v.trim().length < 8)
                        ? 'Enter a full delivery address'
                        : null,
                  ),
                  const SizedBox(height: 24),
                  Text('Payment method', style: context.h4),
                  const SizedBox(height: 12),
                  for (final m in PaymentMethod.values)
                    _PayTile(
                      icon: icons[m]!,
                      label: m.label,
                      selected: _method == m,
                      onTap: () => setState(() => _method = m),
                    ),
                  const SizedBox(height: 24),
                  Text('Order summary', style: context.h4),
                  const SizedBox(height: 12),
                  AppCard(
                    child: Column(
                      children: [
                        for (final l in cart.lines)
                          SummaryRow(
                            label: '${l.qty} × ${l.item.name}',
                            value: naira(l.item.price * l.qty),
                          ),
                        const Divider(height: 20),
                        SummaryRow(label: 'Subtotal', value: naira(cart.subtotal)),
                        SummaryRow(label: 'Delivery fee', value: naira(cart.deliveryFee)),
                        SummaryRow(label: 'Total', value: naira(cart.total), bold: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    label: 'Place order · ${naira(cart.total)}',
                    isLoading: _busy,
                    onPressed: _placeOrder,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PayTile extends StatelessWidget {
  const _PayTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryTint : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : Colors.grey.shade300,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: selected ? AppColors.primary : AppColors.textMuted),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: context.bodyMedium)),
              if (selected)
                const Icon(Icons.check_circle_rounded, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}