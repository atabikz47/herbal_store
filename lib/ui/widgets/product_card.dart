import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../state/cart_controller.dart';
import '../../state/favorites_controller.dart';
import '../product_actions.dart';
import '../theme.dart';
import 'common.dart';
import 'product_image.dart';

/// Grid card for a product. Height is flexible, so long names never overflow.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoritesController, bool>(
      (favorites) => favorites.contains(product.id),
    );
    final inBag = context.select<CartController, int>(
      (cart) => cart.quantityOf(product.id),
    );

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => ProductActions.openDetails(context, product),
        child: Ink(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(AppSpacing.radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ProductImage(product: product, iconSize: 44),
                    if (product.hasDiscount)
                      Positioned(
                        left: 10,
                        top: 10,
                        child: _Badge(
                          label: '-${product.discountPercent}%',
                          color: AppColors.clay,
                        ),
                      )
                    else if (product.isOutOfStock)
                      const Positioned(
                        left: 10,
                        top: 10,
                        child: _Badge(label: 'Sold out', color: AppColors.muted),
                      ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Material(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        child: IconButton(
                          tooltip: isFavorite
                              ? 'Remove from favourites'
                              : 'Save to favourites',
                          visualDensity: VisualDensity.compact,
                          iconSize: 20,
                          onPressed: () =>
                              ProductActions.toggleFavorite(context, product),
                          icon: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavorite ? AppColors.clay : AppColors.forest,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (product.packSize.isNotEmpty) product.packSize,
                        if (product.manufacturer != null) product.manufacturer!,
                      ].join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: PriceText(
                            price: product.price,
                            compareAtPrice: product.compareAtPrice,
                            size: 14,
                          ),
                        ),
                        _AddButton(product: product, inBag: inBag),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.product, required this.inBag});

  final Product product;
  final int inBag;

  @override
  Widget build(BuildContext context) {
    final enabled = product.isPurchasable;
    return SizedBox(
      width: 36,
      height: 36,
      child: IconButton.filled(
        tooltip: enabled
            ? (inBag > 0 ? 'Add another ($inBag in bag)' : 'Add to bag')
            : 'Not available',
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          backgroundColor: inBag > 0 ? AppColors.clay : AppColors.forest,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.line,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: enabled ? () => ProductActions.addToBag(context, product) : null,
        icon: inBag > 0
            ? Text(
                '$inBag',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              )
            : const Icon(Icons.add_rounded, size: 20),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Grid delegate used everywhere products are listed.
const productGridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 230,
  mainAxisExtent: 286,
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
);
