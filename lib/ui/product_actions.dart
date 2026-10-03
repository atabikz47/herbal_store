import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../state/cart_controller.dart';
import '../state/favorites_controller.dart';
import '../state/nav_controller.dart';
import '../state/session_controller.dart';
import 'screens/auth_screen.dart';
import 'screens/product_detail_screen.dart';
import 'widgets/common.dart';

/// Shared actions used by product cards, the detail page and favourites.
class ProductActions {
  const ProductActions._();

  static void addToBag(BuildContext context, Product product, {int quantity = 1}) {
    final error = context.read<CartController>().add(product, quantity: quantity);
    if (error != null) {
      showMessage(context, error, isError: true);
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} added to your bag'),
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'VIEW BAG',
            textColor: const Color(0xFFDDE8D5),
            onPressed: () {
              if (!context.mounted) return;
              Navigator.of(context).popUntil((route) => route.isFirst);
              context.read<NavController>().goTo(AppTab.bag);
            },
          ),
        ),
      );
  }

  static Future<void> toggleFavorite(BuildContext context, Product product) async {
    if (!context.read<SessionController>().isSignedIn) {
      final signedIn = await AuthScreen.open(
        context,
        reason: 'Sign in to save your favourite products.',
      );
      if (!signedIn || !context.mounted) return;
    }
    final error = await context.read<FavoritesController>().toggle(product.id);
    if (error != null && context.mounted) {
      showMessage(context, error, isError: true);
    }
  }

  static void openDetails(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(productId: product.id),
      ),
    );
  }
}
