import 'package:bwari/feature/cart/provider/cart_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum PaymentMethod { card, transfer, cash }

extension PaymentMethodX on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.card => 'Pay with card',
        PaymentMethod.transfer => 'Bank transfer',
        PaymentMethod.cash => 'Cash on delivery',
      };
}

enum OrderStatus { confirmed, preparing, onTheWay, delivered }

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
        OrderStatus.confirmed => 'Order confirmed',
        OrderStatus.preparing => 'Preparing your food',
        OrderStatus.onTheWay => 'On the way',
        OrderStatus.delivered => 'Delivered',
      };

  String get subtitle => switch (this) {
        OrderStatus.confirmed => 'The restaurant has received your order.',
        OrderStatus.preparing => 'Your meal is being prepared.',
        OrderStatus.onTheWay => 'Your rider is heading to you.',
        OrderStatus.delivered => 'Enjoy your meal!',
      };
}

@immutable
class Order {
  const Order({
    required this.id,
    required this.restaurantName,
    required this.lines,
    required this.total,
    required this.address,
    required this.method,
    required this.createdAt,
  });

  final String id;
  final String restaurantName;
  final List<CartLine> lines;
  final int total;
  final String address;
  final PaymentMethod method;
  final DateTime createdAt;

  int get itemCount => lines.fold(0, (s, l) => s + l.qty);

  /// DEMO ONLY: status advances with time so you can see the tracking UI.
  /// Replace with the status returned by your backend.
  OrderStatus get status {
    final s = DateTime.now().difference(createdAt).inSeconds;
    if (s < 8) return OrderStatus.confirmed;
    if (s < 20) return OrderStatus.preparing;
    if (s < 40) return OrderStatus.onTheWay;
    return OrderStatus.delivered;
  }
}

class OrdersNotifier extends Notifier<List<Order>> {
  @override
  List<Order> build() => const [];

  Order place({
    required String restaurantName,
    required List<CartLine> lines,
    required int total,
    required String address,
    required PaymentMethod method,
  }) {
    final order = Order(
      id: 'BW${DateTime.now().millisecondsSinceEpoch % 1000000}',
      restaurantName: restaurantName,
      lines: lines,
      total: total,
      address: address,
      method: method,
      createdAt: DateTime.now(),
    );
    state = [order, ...state];
    return order;
  }

  void clear() => state = const [];
}

final ordersProvider =
    NotifierProvider<OrdersNotifier, List<Order>>(OrdersNotifier.new);