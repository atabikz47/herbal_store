import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../state/cart_controller.dart';
import '../../state/catalog_controller.dart';
import '../../state/favorites_controller.dart';
import '../../utils/format.dart';
import '../product_actions.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_image.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final product = catalog.productById(widget.productId);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(
          icon: Icons.inventory_2_outlined,
          title: 'Product unavailable',
          message: 'This product is no longer in our store.',
          actionLabel: 'Go back',
          onAction: () => Navigator.of(context).pop(),
        ),
      );
    }

    final isFavorite = context.select<FavoritesController, bool>(
      (favorites) => favorites.contains(product.id),
    );
    final inBag = context.select<CartController, int>(
      (cart) => cart.quantityOf(product.id),
    );
    final category = catalog.categoryById(product.categoryId);
    final settings = catalog.settings;
    final maxQty = (product.maxOrderQuantity - inBag).clamp(1, 99);
    if (_quantity > maxQty) _quantity = maxQty;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 360,
            pinned: true,
            backgroundColor: AppColors.cream,
            leading: Padding(
              padding: const EdgeInsets.all(6),
              child: _RoundIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(6),
                child: _RoundIconButton(
                  icon: isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: isFavorite ? AppColors.clay : AppColors.forest,
                  tooltip: isFavorite
                      ? 'Remove from favourites'
                      : 'Save to favourites',
                  onPressed: () =>
                      ProductActions.toggleFavorite(context, product),
                ),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ProductImage(product: product, iconSize: 96),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page, 20, AppSpacing.page, 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (category != null)
                    Text(
                      category.name.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.clay,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(product.name, style: displayStyle(size: 28)),
                  const SizedBox(height: 6),
                  Text(
                    [
                      if (product.packSize.isNotEmpty) product.packSize,
                      if (product.manufacturer != null)
                        'by ${product.manufacturer}',
                    ].join('  ·  '),
                    style: const TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: PriceText(
                          price: product.price,
                          compareAtPrice: product.compareAtPrice,
                          size: 24,
                        ),
                      ),
                      _StockPill(product: product),
                    ],
                  ),
                  if (product.hasDiscount) ...[
                    const SizedBox(height: 6),
                    Text(
                      'You save ${formatRupees(product.compareAtPrice! - product.price!)} '
                      '(${product.discountPercent}% off)',
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text('About this product', style: displayStyle(size: 18)),
                  const SizedBox(height: 8),
                  Text(
                    product.description.trim().isNotEmpty
                        ? product.description
                        : '${product.name} from our ${category?.name.toLowerCase() ?? 'herbal'} '
                              'collection. Carefully sourced and packed fresh '
                              'for your order.',
                    style: const TextStyle(height: 1.55, color: Color(0xFF3B443E)),
                  ),
                  const SizedBox(height: 24),
                  Panel(
                    child: Column(
                      children: [
                        const _InfoRow(
                          icon: Icons.payments_outlined,
                          title: 'Cash on delivery',
                          subtitle: 'Pay when your order arrives.',
                        ),
                        const Divider(height: 24),
                        _InfoRow(
                          icon: Icons.local_shipping_outlined,
                          title: settings.deliveryFee == 0
                              ? 'Free delivery'
                              : 'Delivery ${formatRupees(settings.deliveryFee)}',
                          subtitle: settings.freeDeliveryThreshold != null
                              ? 'Free on orders over '
                                    '${formatRupees(settings.freeDeliveryThreshold!)}.'
                              : 'Delivered to your doorstep.',
                        ),
                        if (!product.hasPrice &&
                            settings.contactPhone.trim().isNotEmpty) ...[
                          const Divider(height: 24),
                          _InfoRow(
                            icon: Icons.phone_outlined,
                            title: 'Ask for the price',
                            subtitle: 'Call or WhatsApp ${settings.contactPhone}',
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 12, AppSpacing.page, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: product.isPurchasable
              ? Row(
                  children: [
                    QuantityStepper(
                      quantity: _quantity,
                      max: maxQty,
                      onChanged: (value) =>
                          setState(() => _quantity = value.clamp(1, maxQty)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: inBag >= product.maxOrderQuantity
                            ? null
                            : () {
                                ProductActions.addToBag(
                                  context,
                                  product,
                                  quantity: _quantity,
                                );
                                setState(() => _quantity = 1);
                              },
                        icon: const Icon(Icons.shopping_bag_outlined, size: 20),
                        label: Text(
                          inBag > 0
                              ? 'Add more · ${formatRupees(product.price! * _quantity)}'
                              : 'Add to bag · ${formatRupees(product.price! * _quantity)}',
                        ),
                      ),
                    ),
                  ],
                )
              : FilledButton(
                  onPressed: null,
                  child: Text(
                    product.isOutOfStock ? 'Out of stock' : 'Price on request',
                  ),
                ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color = AppColors.forest,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 1,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, color: color),
      ),
    );
  }
}

class _StockPill extends StatelessWidget {
  const _StockPill({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final (label, color) = product.isOutOfStock
        ? ('Out of stock', AppColors.danger)
        : product.isLowStock
        ? ('Only ${product.stock} left', AppColors.warning)
        : !product.hasPrice
        ? ('Ask for price', AppColors.muted)
        : ('In stock', AppColors.success);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.sage,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.forest, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(color: AppColors.muted, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
