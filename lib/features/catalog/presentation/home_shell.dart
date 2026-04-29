import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:store_mobile/app/router.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';

/// Bottom-nav shell for authenticated routes.
class HomeShell extends StatelessWidget {
  const HomeShell({required this.child, super.key});
  final Widget child;

  static const _tabs = [
    _TabSpec(AppRoute.home, Icons.storefront_outlined, Icons.storefront, 'Shop'),
    _TabSpec(
      AppRoute.cart,
      Icons.shopping_bag_outlined,
      Icons.shopping_bag,
      'Cart',
    ),
    _TabSpec(
      AppRoute.orders,
      Icons.receipt_long_outlined,
      Icons.receipt_long,
      'Orders',
    ),
    _TabSpec(
      AppRoute.account,
      Icons.person_outline,
      Icons.person,
      'Account',
    ),
  ];

  int _indexFor(String location) {
    final i = _tabs.indexWhere((t) => location.startsWith(t.path));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final selected = _indexFor(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(boxShadow: AppTokens.shadowSm),
        child: BottomNavigationBar(
          currentIndex: selected,
          onTap: (i) => context.go(_tabs[i].path),
          items: [
            for (final t in _tabs)
              BottomNavigationBarItem(
                icon: Icon(t.icon),
                activeIcon: Icon(t.activeIcon),
                label: t.label,
              ),
          ],
        ),
      ),
    );
  }
}

class _TabSpec {
  const _TabSpec(this.path, this.icon, this.activeIcon, this.label);
  final String path;
  final IconData icon;
  final IconData activeIcon;
  final String label;
}
