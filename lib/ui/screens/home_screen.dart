import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/category.dart';
import '../../models/product.dart';
import '../../state/catalog_controller.dart';
import '../../state/nav_controller.dart';
import '../../state/session_controller.dart';
import '../../utils/format.dart';
import '../contact_actions.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';
import 'assistant_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final nav = context.read<NavController>();

    Widget body;
    if (!catalog.hasLoaded && catalog.isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (!catalog.hasLoaded && catalog.error != null) {
      body = ErrorRetry(message: catalog.error!, onRetry: catalog.load);
    } else {
      body = RefreshIndicator(
        color: AppColors.forest,
        onRefresh: catalog.load,
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: _HomeHeader()),
            if (catalog.settings.announcement.trim().isNotEmpty)
              SliverToBoxAdapter(
                child: _AnnouncementBar(text: catalog.settings.announcement),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.page,
                  8,
                  AppSpacing.page,
                  0,
                ),
                child: _SearchPill(
                  onTap: () => nav.openShop(focusSearch: true),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.page),
                child: _HeroBanner(onShop: () => nav.openShop()),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.page,
                  0,
                  AppSpacing.page,
                  20,
                ),
                child: _AssistantActions(),
              ),
            ),
            SliverToBoxAdapter(child: _TrustRow(catalog: catalog)),
            if (catalog.topLevelCategories.isNotEmpty) ...[
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.page,
                    28,
                    AppSpacing.page,
                    12,
                  ),
                  child: SectionHeader(
                    title: 'Shop by category',
                    subtitle: 'Find exactly what you need',
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: _CategoryStrip(
                  categories: catalog.topLevelCategories,
                  countFor: catalog.productCountIn,
                  onTap: (category) => nav.openShop(categoryId: category.id),
                ),
              ),
            ],
            if (catalog.featuredProducts.isNotEmpty)
              _ProductRail(
                title: 'Featured',
                subtitle: 'Our most-loved essentials',
                products: catalog.featuredProducts,
                onSeeAll: () => nav.openShop(),
              ),
            if (catalog.onSaleProducts.isNotEmpty)
              _ProductRail(
                title: 'On sale',
                subtitle: 'Limited-time prices',
                products: catalog.onSaleProducts,
                onSeeAll: () => nav.openShop(),
              ),
            for (final category in catalog.topLevelCategories)
              if (catalog.productCountIn(category.id) > 0)
                _ProductRail(
                  title: category.name,
                  products: catalog
                      .browse(categoryId: category.id)
                      .take(10)
                      .toList(),
                  onSeeAll: () => nav.openShop(categoryId: category.id),
                ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      );
    }

    return Scaffold(body: SafeArea(bottom: false, child: body));
  }
}

class _AssistantActions extends StatelessWidget {
  const _AssistantActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const AssistantScreen(),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.forest,
              minimumSize: const Size.fromHeight(64),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radius),
              ),
            ),
            icon: const Icon(Icons.auto_awesome_rounded, size: 23),
            label: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Ask our herbal assistant'),
                Text(
                  'Find products for your needs',
                  style: TextStyle(
                    color: AppColors.sage,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => openDoctorWhatsApp(context),
            icon: const Icon(Icons.chat_rounded, color: Color(0xFF168A55)),
            label: const Text('Consult a professional on WhatsApp'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: Colors.white,
              foregroundColor: AppColors.forest,
              side: const BorderSide(color: AppColors.line),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final greeting = session.isSignedIn
        ? 'Welcome back, ${session.displayName.split(' ').first}'
        : 'Welcome to Herbify';
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, 12, 8, 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BrandMark(compact: true),
                const SizedBox(height: 6),
                Text(
                  greeting,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Favourites',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const FavoritesScreen()),
            ),
            icon: const Icon(Icons.favorite_border_rounded),
          ),
        ],
      ),
    );
  }
}

class _AnnouncementBar extends StatelessWidget {
  const _AnnouncementBar({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.claySoft,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Row(
        children: [
          const Icon(Icons.campaign_outlined, size: 18, color: AppColors.clay),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF7A3E1F),
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchPill extends StatelessWidget {
  const _SearchPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Ink(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.line),
          ),
          child: const Row(
            children: [
              Icon(Icons.search_rounded, color: AppColors.muted),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Search herbs, honey, remedies…',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onShop});

  final VoidCallback onShop;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [AppColors.forest, AppColors.forestSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            bottom: -40,
            child: Icon(
              Icons.spa_rounded,
              size: 190,
              color: Colors.white.withValues(alpha: 0.07),
            ),
          ),
          Positioned(
            right: 70,
            top: -20,
            child: Icon(
              Icons.eco_rounded,
              size: 90,
              color: Colors.white.withValues(alpha: 0.05),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'BOTANICAL GOODS',
                    style: TextStyle(
                      color: AppColors.sage,
                      fontSize: 11,
                      letterSpacing: 1.4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'The ritual of\nrooted living',
                  style: displayStyle(size: 30, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  'Thoughtfully sourced herbs, honey and traditional '
                  'remedies — delivered to your door.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onShop,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.clay,
                    minimumSize: const Size(0, 46),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Shop the collection'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustRow extends StatelessWidget {
  const _TrustRow({required this.catalog});

  final CatalogController catalog;

  @override
  Widget build(BuildContext context) {
    final settings = catalog.settings;
    final threshold = settings.freeDeliveryThreshold;
    final deliveryText = threshold != null
        ? 'Free delivery over ${formatRupees(threshold)}'
        : settings.deliveryFee == 0
        ? 'Free delivery'
        : 'Delivery ${formatRupees(settings.deliveryFee)}';
    final items = [
      (Icons.payments_outlined, 'Cash on delivery'),
      (Icons.local_shipping_outlined, deliveryText),
      (Icons.verified_outlined, 'Carefully sourced'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                  border: Border.all(color: AppColors.line),
                ),
                child: Column(
                  children: [
                    Icon(items[i].$1, color: AppColors.forest, size: 22),
                    const SizedBox(height: 6),
                    Text(
                      items[i].$2,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryStrip extends StatelessWidget {
  const _CategoryStrip({
    required this.categories,
    required this.countFor,
    required this.onTap,
  });

  final List<Category> categories;
  final int Function(String categoryId) countFor;
  final ValueChanged<Category> onTap;

  static IconData iconFor(String id) {
    if (id.contains('herb')) return Icons.eco_rounded;
    if (id.contains('premium')) return Icons.auto_awesome_rounded;
    if (id.contains('packed')) return Icons.inventory_2_outlined;
    if (id.contains('medic')) return Icons.medication_outlined;
    if (id.contains('honey')) return Icons.water_drop_outlined;
    if (id.contains('tea')) return Icons.emoji_food_beverage_outlined;
    return Icons.spa_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 124,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              onTap: () => onTap(category),
              child: Ink(
                width: 128,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  border: Border.all(color: AppColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.sage,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        iconFor(category.id),
                        size: 20,
                        color: AppColors.forest,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      category.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${countFor(category.id)} products',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProductRail extends StatelessWidget {
  const _ProductRail({
    required this.title,
    required this.products,
    required this.onSeeAll,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Product> products;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.page, 28, 8, 12),
            child: SectionHeader(
              title: title,
              subtitle: subtitle,
              actionLabel: 'See all',
              onAction: onSeeAll,
            ),
          ),
          SizedBox(
            height: productGridDelegate.mainAxisExtent,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) => SizedBox(
                width: 176,
                child: ProductCard(product: products[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
