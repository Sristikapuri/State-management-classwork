class CartState {
  const CartState({this.quantities = const {}});

  final Map<String, int> quantities;

  int quantityFor(String itemId) => quantities[itemId] ?? 0;

  int get totalItemCount =>
      quantities.values.fold<int>(0, (sum, qty) => sum + qty);

  bool get isEmpty => totalItemCount == 0;

  CartState addItem(String itemId) {
    final current = quantityFor(itemId);
    return CartState(
      quantities: {...quantities, itemId: current + 1},
    );
  }

  CartState removeItem(String itemId) {
    final current = quantityFor(itemId);
    if (current <= 0) return this;

    final updated = Map<String, int>.from(quantities);
    if (current == 1) {
      updated.remove(itemId);
    } else {
      updated[itemId] = current - 1;
    }
    return CartState(quantities: updated);
  }

  CartState clear() => const CartState();
}
