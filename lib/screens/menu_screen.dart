import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management_classwork/models/menu_item.dart';
import 'package:state_management_classwork/theme/app_colors.dart';
import 'package:state_management_classwork/theme/app_theme.dart';
import 'package:state_management_classwork/view_model/menu_view_model.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = ref.watch(menuProvider);

    return Scaffold(
      backgroundColor: AppColors.creamBackground,
      body: Column(
        children: [
          const HimalayanBrewHeader(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: menu.length,
                    separatorBuilder: (_, _) => const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.divider,
                    ),
                    itemBuilder: (context, index) =>
                        MenuItemRow(item: menu[index]),
                  ),
                ),
              ),
            ),
          ),
          const CartBottomBar(),
        ],
      ),
    );
  }
}

class HimalayanBrewHeader extends ConsumerWidget {
  const HimalayanBrewHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ColoredBox(
      color: AppColors.headerBrown,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Himalayan Brew', style: AppTheme.appTitle),
                    SizedBox(height: 6),
                    Text('Order in-store', style: AppTheme.appSubtitle),
                  ],
                ),
              ),
              const CartBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

class CartBadge extends ConsumerWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      cartProvider.select((cart) => cart.totalItemCount),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: SizedBox(
        width: 32,
        height: 32,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Align(
              alignment: Alignment.center,
              child: Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 26,
              ),
            ),
            if (count > 0)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.badgeGold,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: AppTheme.badgeCount,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class MenuItemRow extends StatelessWidget {
  const MenuItemRow({super.key, required this.item});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.iconTileBeige,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.coffee_outlined,
              color: AppColors.textPrimary,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTheme.itemName),
                const SizedBox(height: 4),
                Text('NPR ${item.priceNpr}', style: AppTheme.itemPrice),
              ],
            ),
          ),
          ItemQuantityControls(itemId: item.id),
        ],
      ),
    );
  }
}

class ItemQuantityControls extends ConsumerWidget {
  const ItemQuantityControls({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantity = ref.watch(
      cartProvider.select((cart) => cart.quantityFor(itemId)),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _QuantityCircleButton(
          icon: Icons.remove,
          enabled: quantity > 0,
          onPressed: quantity > 0
              ? () => ref.read(cartProvider.notifier).decrement(itemId)
              : null,
        ),
        SizedBox(
          width: 28,
          child: Text('$quantity', textAlign: TextAlign.center, style: AppTheme.quantity),
        ),
        _QuantityCircleButton(
          icon: Icons.add,
          enabled: true,
          onPressed: () => ref.read(cartProvider.notifier).increment(itemId),
        ),
      ],
    );
  }
}

class _QuantityCircleButton extends StatelessWidget {
  const _QuantityCircleButton({
    required this.icon,
    required this.enabled,
    this.onPressed,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onPressed : null,
        customBorder: const CircleBorder(),
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: enabled ? AppColors.quantityBorder : AppColors.divider,
              width: 1.5,
            ),
          ),
          child: Icon(
            icon,
            size: 18,
            color: enabled ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class CartBottomBar extends ConsumerWidget {
  const CartBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ColoredBox(
      color: AppColors.creamBackground,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(child: CartTotalPrice()),
            const SizedBox(width: 12),
            PlaceOrderButton(
              onPlaceOrder: () {
                ref.read(cartProvider.notifier).placeOrder();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Order placed successfully!'),
                    backgroundColor: AppColors.headerBrown,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        ),
      ),
    );
  }
}

class CartTotalPrice extends ConsumerWidget {
  const CartTotalPrice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(cartTotalPriceProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('TOTAL', style: AppTheme.totalLabel),
        const SizedBox(height: 2),
        Text('NPR $total', style: AppTheme.totalAmount),
      ],
    );
  }
}

class PlaceOrderButton extends ConsumerWidget {
  const PlaceOrderButton({super.key, required this.onPlaceOrder});

  final VoidCallback onPlaceOrder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEmpty = ref.watch(cartProvider.select((cart) => cart.isEmpty));

    return Material(
      color: isEmpty ? AppColors.disabledButton : AppColors.headerBrown,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: isEmpty ? null : onPlaceOrder,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Place order',
                style: AppTheme.placeOrder.copyWith(
                  color: Colors.white.withValues(
                    alpha: isEmpty ? 0.65 : 1,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward,
                size: 18,
                color: Colors.white.withValues(alpha: isEmpty ? 0.65 : 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
