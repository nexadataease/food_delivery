import 'package:bwari/feature/food/data/food_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class CartLine {
  const CartLine(this.item, this.qty);
  final MenuItem item;
  final int qty;
}

@immutable
class CartState {
  const CartState({this.restaurant, this.lines = const []});

  final Restaurant? restaurant;
  final List<CartLine> lines;

  int get count => lines.fold(0, (s, l) => s + l.qty);
  int get subtotal => lines.fold(0, (s, l) => s + l.item.price * l.qty);
  int get deliveryFee => lines.isEmpty ? 0 : (restaurant?.deliveryFee ?? 0);
  int get total => subtotal + deliveryFee;

  int qtyOf(String itemId) {
    for (final l in lines) {
      if (l.item.id == itemId) return l.qty;
    }
    return 0;
  }
}

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  /// A cart holds one restaurant at a time. Adding from a different
  /// restaurant replaces the cart (the UI asks the user to confirm first).
  void add(Restaurant restaurant, MenuItem item) {
    if (state.restaurant?.id != restaurant.id) {
      state = CartState(restaurant: restaurant, lines: [CartLine(item, 1)]);
      return;
    }
    final lines = [...state.lines];
    final i = lines.indexWhere((l) => l.item.id == item.id);
    if (i == -1) {
      lines.add(CartLine(item, 1));
    } else {
      lines[i] = CartLine(item, lines[i].qty + 1);
    }
    state = CartState(restaurant: restaurant, lines: lines);
  }

  void remove(MenuItem item) {
    final lines = <CartLine>[];
    for (final l in state.lines) {
      if (l.item.id == item.id) {
        if (l.qty > 1) lines.add(CartLine(l.item, l.qty - 1));
      } else {
        lines.add(l);
      }
    }
    state = lines.isEmpty
        ? const CartState()
        : CartState(restaurant: state.restaurant, lines: lines);
  }

  void clear() => state = const CartState();
}

final cartProvider =
    NotifierProvider<CartNotifier, CartState>(CartNotifier.new);