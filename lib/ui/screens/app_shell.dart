import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/cart_controller.dart';
import '../../state/nav_controller.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'orders_screen.dart';
import 'shop_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavController>();
    final bagCount = context.select<CartController, int>((cart) => cart.itemCount);

    return PopScope(
      // Android back button returns to Home before leaving the app.
      canPop: nav.tab == AppTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) nav.goTo(AppTab.home);
      },
      child: Scaffold(
        body: IndexedStack(
          index: nav.tab.index,
          children: const [
            HomeScreen(),
            ShopScreen(),
            CartScreen(),
            OrdersScreen(),
            AccountScreen(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: nav.tab.index,
          onDestinationSelected: (index) => nav.goTo(AppTab.values[index]),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront_rounded),
              label: 'Shop',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: bagCount > 0,
                label: Text(bagCount > 99 ? '99+' : '$bagCount'),
                child: const Icon(Icons.shopping_bag_outlined),
              ),
              selectedIcon: Badge(
                isLabelVisible: bagCount > 0,
                label: Text(bagCount > 99 ? '99+' : '$bagCount'),
                child: const Icon(Icons.shopping_bag_rounded),
              ),
              label: 'Bag',
            ),
            const NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Orders',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
