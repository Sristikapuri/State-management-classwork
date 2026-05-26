import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management_classwork/models/menu_item.dart';
import 'package:state_management_classwork/state/cart_state.dart';

/// (a) Menu list — [Provider]: fixed, read-only data for this milestone; no notifier logic.
final menuProvider = Provider<List<MenuItem>>((ref) {
  return const [
    MenuItem(id: 'everest_espresso', name: 'Everest Espresso', priceNpr: 220),
    MenuItem(id: 'annapurna_latte', name: 'Annapurna Latte', priceNpr: 280),
    MenuItem(
      id: 'langtang_cappuccino',
      name: 'Langtang Cappuccino',
      priceNpr: 260,
    ),
    MenuItem(id: 'pokhara_mocha', name: 'Pokhara Mocha', priceNpr: 320),
    MenuItem(id: 'sherpa_cold_brew', name: 'Sherpa Cold Brew', priceNpr: 300),
  ];
});

/// (b) Cart — [NotifierProvider]: quantities change on +/- and place order.
final cartProvider = NotifierProvider<CartNotifier, CartState>(
  CartNotifier.new,
);

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  void increment(String itemId) => state = state.addItem(itemId);

  void decrement(String itemId) => state = state.removeItem(itemId);

  void placeOrder() => state = state.clear();
}

/// (c) Total item count — [Provider]: derived snapshot from cart; widgets can [select] it.
final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.totalItemCount;
});

/// (d) Cart total price — [Provider]: derived from cart quantities × menu prices.
final cartTotalPriceProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  final menu = ref.watch(menuProvider);
  var total = 0;
  for (final item in menu) {
    total += item.priceNpr * cart.quantityFor(item.id);
  }
  return total;
});
