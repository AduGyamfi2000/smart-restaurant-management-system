import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/widgets/user_menu.dart';
import '../../../providers/cart_controller.dart';
import 'cart_screen.dart';
import 'customer_home_screen.dart';
import 'customer_orders_screen.dart';
import 'menu_screen.dart';

/// The customer app shell with bottom navigation across Home, Menu, Cart and
/// Orders.
class CustomerShell extends ConsumerStatefulWidget {
  const CustomerShell({super.key});

  @override
  ConsumerState<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends ConsumerState<CustomerShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cartCount = ref.watch(cartControllerProvider).itemCount;

    final titles = [l10n.home, l10n.menu, l10n.cart, l10n.orders];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
        actions: const [UserMenuActions()],
      ),
      body: IndexedStack(
        index: _index,
        children: const [
          CustomerHomeScreen(),
          MenuScreen(),
          CartScreen(),
          CustomerOrdersScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.home,
          ),
          NavigationDestination(
            icon: const Icon(Icons.restaurant_menu_outlined),
            selectedIcon: const Icon(Icons.restaurant_menu),
            label: l10n.menu,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart),
            ),
            label: l10n.cart,
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long_outlined),
            selectedIcon: const Icon(Icons.receipt_long),
            label: l10n.orders,
          ),
        ],
      ),
    );
  }
}
