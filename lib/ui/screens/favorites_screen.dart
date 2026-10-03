import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../state/catalog_controller.dart';
import '../../state/favorites_controller.dart';
import '../../state/nav_controller.dart';
import '../../state/session_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';
import 'auth_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final catalog = context.watch<CatalogController>();
    final favoriteIds = context.watch<FavoritesController>().ids;
    final products = favoriteIds
        .map(catalog.productById)
        .whereType<Product>()
        .toList();

    Widget body;
    if (!session.isSignedIn) {
      body = EmptyState(
        icon: Icons.favorite_border_rounded,
        title: 'Save what you love',
        message: 'Sign in to keep a list of your favourite products.',
        actionLabel: 'Sign in',
        onAction: () => AuthScreen.open(context),
      );
    } else if (products.isEmpty) {
      body = EmptyState(
        icon: Icons.favorite_border_rounded,
        title: 'No favourites yet',
        message: 'Tap the heart on any product to save it here.',
        actionLabel: 'Browse products',
        onAction: () {
          context.read<NavController>().openShop();
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      );
    } else {
      body = GridView.builder(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 24),
        gridDelegate: productGridDelegate,
        itemCount: products.length,
        itemBuilder: (context, index) => ProductCard(product: products[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: body,
    );
  }
}
