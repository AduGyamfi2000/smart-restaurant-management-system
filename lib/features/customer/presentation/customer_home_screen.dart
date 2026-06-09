import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../domain/entities/menu_item.dart';
import '../../../providers/cart_controller.dart';
import '../../../providers/data_providers.dart';
import '../../../providers/session_controller.dart';
import 'widgets/menu_item_card.dart';

/// Customer landing screen: banner, featured and popular meals.
class CustomerHomeScreen extends ConsumerWidget {
  const CustomerHomeScreen({super.key});

  void _add(BuildContext context, WidgetRef ref, MenuItem item) {
    ref.read(cartControllerProvider.notifier).addItem(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final menu = ref.watch(menuStreamProvider);
    final user = ref.watch(currentUserProvider);

    return AsyncValueView<List<MenuItem>>(
      value: menu,
      data: (items) {
        final featured = items
            .where((item) => item.category.name == 'specials')
            .toList();
        final popular = [...items]
          ..sort((a, b) => b.rating.compareTo(a.rating));

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Banner(name: user?.name ?? 'Guest'),
            const SizedBox(height: 20),
            if (featured.isNotEmpty) ...[
              _SectionHeader(title: l10n.featured),
              const SizedBox(height: 8),
              _HorizontalList(
                items: featured,
                onTap: (item) => context.push('/item/${item.id}'),
                onAdd: (item) => _add(context, ref, item),
              ),
              const SizedBox(height: 20),
            ],
            _SectionHeader(title: l10n.popularMeals),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: popular.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                childAspectRatio: 0.72,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = popular[index];
                return MenuItemCard(
                  item: item,
                  onTap: () => context.push('/item/${item.id}'),
                  onAdd: () => _add(context, ref, item),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [scheme.primary, scheme.tertiary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Akwaaba, $name',
            style: TextStyle(
              color: scheme.onPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Fresh Ghanaian flavours, delivered fast.',
            style: TextStyle(color: scheme.onPrimary.withValues(alpha: 0.9)),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
  );
}

class _HorizontalList extends StatelessWidget {
  const _HorizontalList({
    required this.items,
    required this.onTap,
    required this.onAdd,
  });

  final List<MenuItem> items;
  final void Function(MenuItem) onTap;
  final void Function(MenuItem) onAdd;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = items[index];
          return SizedBox(
            width: 200,
            child: MenuItemCard(
              item: item,
              onTap: () => onTap(item),
              onAdd: () => onAdd(item),
            ),
          );
        },
      ),
    );
  }
}
