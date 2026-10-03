import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../theme.dart';

/// Product photo with a tasteful placeholder when there is no image or the
/// image fails to load.
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.product,
    this.borderRadius = BorderRadius.zero,
    this.iconSize = 48,
  });

  final Product product;
  final BorderRadius borderRadius;
  final double iconSize;

  static const _tints = [
    Color(0xFFE4ECDD),
    Color(0xFFF1E6D6),
    Color(0xFFE9E3D3),
    Color(0xFFF3E1D6),
    Color(0xFFDDE7E1),
    Color(0xFFEDE5DA),
  ];

  IconData get _icon {
    final category = product.categoryId;
    if (category.contains('herb')) return Icons.eco_rounded;
    if (category.contains('premium')) return Icons.auto_awesome_rounded;
    if (category.contains('packed')) return Icons.inventory_2_outlined;
    final pack = product.packSize.toLowerCase();
    if (pack.contains('ml')) return Icons.water_drop_outlined;
    return Icons.medication_liquid_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final seed = product.name.codeUnits.fold<int>(0, (sum, unit) => sum + unit);
    final tint = _tints[seed % _tints.length];
    final placeholder = ColoredBox(
      color: tint,
      child: Center(
        child: Icon(
          _icon,
          size: iconSize,
          color: AppColors.forest.withValues(alpha: 0.55),
        ),
      ),
    );

    final url = product.imageUrl;
    return ClipRRect(
      borderRadius: borderRadius,
      child: url == null
          ? placeholder
          : Image.network(
              url,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              loadingBuilder: (context, child, progress) =>
                  progress == null ? child : ColoredBox(color: tint),
              errorBuilder: (context, error, stackTrace) => placeholder,
            ),
    );
  }
}
