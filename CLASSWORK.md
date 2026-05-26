# Riverpod Classwork — Himalayan Brew

## Scenario summary

In-store ordering app for **Himalayan Brew**: five hardcoded coffees, per-item +/- quantities, cart badge, bottom total, place-order flow, and **selective rebuilds** (e.g. tapping + on Latte must not rebuild Espresso).

---

## Task (a) — State classification

| State | Choice | Justification |
|-------|--------|----------------|
| **(a) Menu items list** | `Provider` | Fixed for this milestone; read-only with no mutation or side effects. A `Notifier` would add complexity without benefit. |
| **(b) Cart contents** | `NotifierProvider` | Quantities change on every +/- and are cleared on place order. Mutation belongs in a notifier; widgets only call methods on `cartProvider.notifier`. |
| **(c) Total item count** | `Provider` (derived) | Computed from cart (`sum` of quantities). Exposing it as a provider documents the derived value; UI can also `select` on `cartProvider` for finer rebuild control. |
| **(d) Cart total price** | `Provider` (derived) | Computed from cart + menu prices. Same pattern as (c): single source of truth in cart, price logic stays out of widgets. |

---

## Task (b) — Provider implementation

See `lib/screens/menu_screen.dart` (providers at top) and `lib/state/cart_state.dart`.

- `menuProvider` — static list  
- `cartProvider` — `CartNotifier` with immutable `CartState` (`addItem`, `removeItem`, `clear`)  
- `cartItemCountProvider` / `cartTotalPriceProvider` — derived providers  

---

## Task (c) — Selective rebuilding

| UI part | Mechanism |
|---------|-----------|
| Per-row quantity | `ref.watch(cartProvider.select((c) => c.quantityFor(itemId)))` in `ItemQuantityControls` |
| Cart badge | `select` on `totalItemCount` in `CartBadge` |
| Total price | `ref.watch(cartTotalPriceProvider)` in `CartTotalPrice` |
| Place order enabled | `select` on `isEmpty` in `PlaceOrderButton` |
| +/- actions | `ref.read(cartProvider.notifier)` — no rebuild subscription |

Row **name/price** live in `MenuItemRow` (`StatelessWidget`) and do not watch cart state.
