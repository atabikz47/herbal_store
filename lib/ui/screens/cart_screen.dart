import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/cart_controller.dart';
import '../../state/catalog_controller.dart';
import '../../state/nav_controller.dart';
import '../../state/session_controller.dart';
import '../../utils/format.dart';
import '../product_actions.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_image.dart';
import 'auth_screen.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _checkout(BuildContext context) async {
    final session = context.read<SessionController>();
    if (!session.isSignedIn) {
      final signedIn = await AuthScreen.open(
        context,
        reason: 'Sign in or create an account to place your order.',
      );
      if (!signedIn || !context.mounted) return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const CheckoutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final catalog = context.watch<CatalogController>();
    final lines = cart.lines;

    if (lines.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Your bag')),
        body: EmptyState(
          icon: Icons.shopping_bag_outlined,
          title: 'Your bag is empty',
          message: 'Browse our herbs, honey and remedies and add your favourites.',
          actionLabel: 'Start shopping',
          onAction: () => context.read<NavController>().openShop(),
        ),
      );
    }

    final waitingForCatalog = !catalog.hasLoaded;
    final settings = catalog.settings;
    final canCheckout = !waitingForCatalog &&
        cart.availableLines.isNotEmpty &&
        settings.acceptingOrders;

    return Scaffold(
      appBar: AppBar(
        title: Text('Your bag (${cart.itemCount})'),
        actions: [
          TextButton(
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Empty your bag?'),
                  content: const Text('All items will be removed.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Keep items'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Empty bag'),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                context.read<CartController>().clear();
              }
            },
            child: const Text('Clear'),
          ),
        ],
      ),
      body: waitingForCatalog && catalog.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 24),
              children: [
                if (!settings.acceptingOrders)
                  const _Notice(
                    icon: Icons.storefront_outlined,
                    text: 'We are not accepting new orders right now. '
                        'Your bag is saved — please check back soon.',
                  ),
                if (cart.hasUnavailableItems)
                  _Notice(
                    icon: Icons.info_outline_rounded,
                    text: 'Some items can’t be ordered right now and won’t be '
                        'included at checkout.',
                    actionLabel: 'Remove them',
                    onAction: cart.removeUnavailable,
                  ),
                for (final line in lines) ...[
                  _CartLineTile(line: line),
                  const SizedBox(height: 10),
                ],
                if (cart.amountToFreeDelivery != null) ...[
                  const SizedBox(height: 4),
                  _FreeDeliveryProgress(
                    remaining: cart.amountToFreeDelivery!,
                    threshold: settings.freeDeliveryThreshold!,
                  ),
                ],
                const SizedBox(height: 14),
                Panel(
                  child: Column(
                    children: [
                      SummaryRow(label: 'Subtotal', value: formatRupees(cart.subtotal)),
                      SummaryRow(
                        label: 'Delivery',
                        value: cart.deliveryFee == 0
                            ? 'Free'
                            : formatRupees(cart.deliveryFee),
                        valueColor: cart.deliveryFee == 0 ? AppColors.success : null,
                      ),
                      const Divider(height: 20),
                      SummaryRow(
                        label: 'Total',
                        value: formatRupees(cart.total),
                        emphasize: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 12, AppSpacing.page, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: FilledButton(
          onPressed: canCheckout ? () => _checkout(context) : null,
          child: Text(
            canCheckout
                ? 'Checkout · ${formatRupees(cart.total)}'
                : settings.acceptingOrders
                ? 'Nothing to check out'
                : 'Ordering paused',
          ),
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartController>();
    final product = line.product;

    return Panel(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: product == null
                ? null
                : () => ProductActions.openDetails(context, product),
            child: SizedBox(
              width: 76,
              height: 76,
              child: product == null
                  ? Container(
                      decoration: BoxDecoration(
                        color: AppColors.sand,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.block_rounded, color: AppColors.muted),
                    )
                  : ProductImage(
                      product: product,
                      iconSize: 30,
                      borderRadius: BorderRadius.circular(12),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product?.name ?? 'Unavailable product',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                if (line.isAvailable && product != null)
                  Text(
                    [
                      if (product.packSize.isNotEmpty) product.packSize,
                      '${formatRupees(product.price ?? 0)} each',
                    ].join(' · '),
                    style: const TextStyle(color: AppColors.muted, fontSize: 12.5),
                  )
                else
                  Text(
                    line.unavailableReason,
                    style: const TextStyle(
                      color: AppColors.danger,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    if (line.isAvailable && product != null)
                      QuantityStepper(
                        compact: true,
                        quantity: line.quantity,
                        max: product.maxOrderQuantity,
                        onChanged: (value) =>
                            cart.setQuantity(line.productId, value),
                      )
                    else
                      TextButton.icon(
                        onPressed: () => cart.remove(line.productId),
                        icon: const Icon(Icons.delete_outline_rounded, size: 18),
                        label: const Text('Remove'),
                      ),
                    const Spacer(),
                    if (line.isAvailable)
                      Text(
                        formatRupees(line.lineTotal),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.forest,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FreeDeliveryProgress extends StatelessWidget {
  const _FreeDeliveryProgress({required this.remaining, required this.threshold});

  final int remaining;
  final int threshold;

  @override
  Widget build(BuildContext context) {
    final progress = (1 - remaining / threshold).clamp(0.0, 1.0);
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.local_shipping_outlined, color: AppColors.forest, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(text: 'Add '),
                      TextSpan(
                        text: formatRupees(remaining),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const TextSpan(text: ' more for free delivery'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: AppColors.sand,
              color: AppColors.forest,
            ),
          ),
        ],
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.icon,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.claySoft,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.clay),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(color: Color(0xFF7A3E1F), height: 1.35)),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ),
    );
  }
}
