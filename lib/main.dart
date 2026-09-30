import 'package:flutter/material.dart';

import 'models/product.dart';
import 'models/store_order.dart';
import 'services/store_controller.dart';

enum BrowseTab {
  all('ALL'),
  herbs('HERBS'),
  packedItems('PACKED ITEMS'),
  premiumProducts('PREMIUM PRODUCTS'),
  medicines('MEDICINES');

  const BrowseTab(this.label);

  final String label;
}

void main() {
  runApp(const HerbalStoreApp());
}

class HerbalStoreApp extends StatelessWidget {
  const HerbalStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Herbify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F3EB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF284E3A),
          primary: const Color(0xFF284E3A),
          secondary: const Color(0xFFD47B49),
          surface: const Color(0xFFF6F3EB),
        ),
        fontFamily: 'Georgia',
      ),
      home: const StoreHomePage(),
    );
  }
}

class StoreHomePage extends StatefulWidget {
  const StoreHomePage({super.key});

  @override
  State<StoreHomePage> createState() => _StoreHomePageState();
}

class _StoreHomePageState extends State<StoreHomePage> {
  static const _homeCategories = [
    ProductCategory.herbs,
    ProductCategory.packedItems,
    ProductCategory.premiumProducts,
  ];

  int _selectedCategory = 0;
  int _selectedPage = 0;
  String _query = '';
  BrowseTab _browseTab = BrowseTab.all;
  ProductCategory _selectedMedicineCategory = ProductCategory.stomachCare;
  late final StoreController _store = StoreController()
    ..addListener(_handleStoreChanged);
  bool _showAdminPanel = false;
  OrderStatus? _adminStatusFilter;

  List<Product> get _visibleProducts {
    if (_selectedPage == 1 && _query.trim().isNotEmpty) {
      return _store.productsFor(ProductCategory.herbs, _query);
    }
    if (_selectedPage == 0) {
      return _store.productsFor(_homeCategories[_selectedCategory], '');
    }
    if (_browseTab == BrowseTab.medicines) {
      return _store.productsFor(_selectedMedicineCategory, '');
    }
    return switch (_browseTab) {
      BrowseTab.all => _store.products,
      BrowseTab.herbs => _store.productsFor(ProductCategory.herbs, ''),
      BrowseTab.packedItems => _store.productsFor(
        ProductCategory.packedItems,
        '',
      ),
      BrowseTab.premiumProducts => _store.productsFor(
        ProductCategory.premiumProducts,
        '',
      ),
      BrowseTab.medicines => const [],
    };
  }

  int get _cartCount => _store.cartCount;

  int get _cartTotal => _store.cartTotalRupees;

  void _handleStoreChanged() {
    if (mounted) setState(() {});
  }

  void _addToCart(Product product) {
    _store.addToCart(product.id);
  }

  @override
  void dispose() {
    _store
      ..removeListener(_handleStoreChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: switch (_selectedPage) {
          0 => _buildCatalogPage(isBrowse: false),
          1 => _buildCatalogPage(isBrowse: true),
          2 => _buildOrdersPage(),
          _ => _buildProfilePage(),
        },
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildCatalogPage({required bool isBrowse}) {
    final products = _visibleProducts;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          sliver: SliverToBoxAdapter(child: _buildHeader()),
        ),
        if (!isBrowse)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
            sliver: SliverToBoxAdapter(child: _buildHero()),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(24, isBrowse ? 28 : 28, 24, 12),
          sliver: SliverToBoxAdapter(
            child: _buildSectionHeading(isBrowse: isBrowse),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          sliver: SliverToBoxAdapter(
            child: isBrowse ? _buildBrowseTabs() : _buildHomeCategoryTabs(),
          ),
        ),
        if (isBrowse && _browseTab == BrowseTab.medicines)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
            sliver: SliverToBoxAdapter(child: _buildMedicineCategoryTabs()),
          ),
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: _EmptyPanel(
                icon: Icons.search_off,
                title: 'No products found',
                message: 'Try another search or category.',
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 36),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildProductCard(products[index]),
                childCount: products.length,
              ),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 290,
                mainAxisExtent: 315,
                crossAxisSpacing: 16,
                mainAxisSpacing: 18,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFFE3EBD8),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFB9CDA9), width: 1.2),
          ),
          child: const Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.local_florist, size: 25, color: Color(0xFF79A83E)),
              Positioned(
                bottom: 7,
                child: Icon(Icons.spa, size: 18, color: Color(0xFF0B4D2B)),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'HERB',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3.2,
                      color: Color(0xFF284E3A),
                    ),
                  ),
                  TextSpan(
                    text: 'IFY',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3.2,
                      color: Color(0xFFD47B49),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 5),
            Text(
              'Founder Atabik Zahid',
              style: TextStyle(
                fontFamily: 'sans',
                fontSize: 10,
                color: Color(0xFF927E68),
              ),
            ),
            SizedBox(height: 4),
            Text(
              'BOTANICAL GOODS',
              style: TextStyle(
                fontFamily: 'sans',
                fontSize: 9,
                letterSpacing: 2.1,
                color: Color(0xFF927E68),
              ),
            ),
            SizedBox(height: 8),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFF0E4D3),
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.eco, size: 12, color: Color(0xFFD47B49)),
                    SizedBox(width: 4),
                    Text(
                      'PURE HERBAL ESSENTIALS',
                      style: TextStyle(
                        fontFamily: 'sans',
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Color(0xFF8D5A3D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Favourites',
          onPressed: _showFavorites,
          icon: const Icon(Icons.favorite_border, color: Color(0xFF284E3A)),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'Shopping bag',
              onPressed: _showCart,
              icon: const Icon(
                Icons.shopping_bag_outlined,
                color: Color(0xFF284E3A),
              ),
            ),
            Positioned(
              right: 1,
              top: 2,
              child: Container(
                width: 17,
                height: 17,
                decoration: const BoxDecoration(
                  color: Color(0xFFD47B49),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$_cartCount',
                    style: const TextStyle(
                      fontFamily: 'sans',
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHero() {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFF284E3A),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -12,
            bottom: -30,
            child: Icon(
              Icons.spa,
              size: 175,
              color: Colors.white.withAlpha(18),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'THE RITUAL OF\nROOTED LIVING',
                style: TextStyle(
                  color: Color(0xFFF5EAD5),
                  fontSize: 29,
                  height: 1.08,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Thoughtfully sourced herbs for your\neveryday wellness ritual.',
                style: TextStyle(
                  color: Color(0xFFC6D0BD),
                  fontFamily: 'sans',
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => setState(() => _selectedCategory = 0),
                icon: const Icon(Icons.arrow_forward, size: 16),
                label: const Text(
                  'EXPLORE COLLECTION',
                  style: TextStyle(
                    fontFamily: 'sans',
                    fontSize: 11,
                    letterSpacing: .7,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFD47B49),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading({required bool isBrowse}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final heading = Text(
          isBrowse ? 'BROWSE PRODUCTS' : 'SHOP BY COLLECTION',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF284E3A),
          ),
        );
        if (!isBrowse) return heading;

        final searchField = SizedBox(
          width: constraints.maxWidth >= 600 ? 260 : constraints.maxWidth,
          height: 38,
          child: TextField(
            onChanged: (value) => setState(() => _query = value),
            style: const TextStyle(fontFamily: 'sans', fontSize: 12),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, size: 18),
              hintText: 'Search all products',
              hintStyle: const TextStyle(fontFamily: 'sans', fontSize: 11),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );

        if (constraints.maxWidth < 480) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [heading, const SizedBox(height: 12), searchField],
          );
        }
        return Row(children: [heading, const Spacer(), searchField]);
      },
    );
  }

  Widget _buildHomeCategoryTabs() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _homeCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selected = index == _selectedCategory;
          return ChoiceChip(
            label: Text(
              _homeCategories[index].label,
              style: TextStyle(
                fontFamily: 'sans',
                fontSize: 11,
                letterSpacing: .4,
                color: selected ? Colors.white : const Color(0xFF6A7568),
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = index),
            selectedColor: const Color(0xFF284E3A),
            backgroundColor: Colors.white,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11),
          );
        },
      ),
    );
  }

  Widget _buildBrowseTabs() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: BrowseTab.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = BrowseTab.values[index];
          final selected = tab == _browseTab;
          return ChoiceChip(
            label: Text(
              tab.label,
              style: TextStyle(
                fontFamily: 'sans',
                fontSize: 11,
                letterSpacing: .4,
                color: selected ? Colors.white : const Color(0xFF6A7568),
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: selected,
            onSelected: (_) => setState(() => _browseTab = tab),
            selectedColor: const Color(0xFF284E3A),
            backgroundColor: Colors.white,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11),
          );
        },
      ),
    );
  }

  Widget _buildMedicineCategoryTabs() {
    final medicineCategories = ProductCategory.values.skip(3).toList();
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: medicineCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = medicineCategories[index];
          final selected = category == _selectedMedicineCategory;
          return ChoiceChip(
            label: Text(category.label),
            selected: selected,
            onSelected: (_) =>
                setState(() => _selectedMedicineCategory = category),
            selectedColor: const Color(0xFFDCE6D8),
            backgroundColor: Colors.white,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11),
          );
        },
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF284E3A).withAlpha(10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: product.color.withAlpha(35),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(4),
                ),
              ),
              child: Stack(
                children: [
                  if (product.imageUrl == null)
                    Center(
                      child: Icon(product.icon, size: 82, color: product.color),
                    )
                  else
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                        child: Image.network(
                          product.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Icon(
                              product.icon,
                              size: 82,
                              color: product.color,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Material(
                      color: Colors.white.withAlpha(225),
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: _store.favorites.contains(product.id)
                            ? 'Remove from favourites'
                            : 'Add to favourites',
                        visualDensity: VisualDensity.compact,
                        onPressed: () => _store.toggleFavorite(product.id),
                        icon: Icon(
                          _store.favorites.contains(product.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color: const Color(0xFF284E3A),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 13, 15, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.category.label,
                  style: const TextStyle(
                    fontFamily: 'sans',
                    fontSize: 9,
                    letterSpacing: 1.2,
                    color: Color(0xFFD47B49),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF284E3A),
                  ),
                ),
                if (product.manufacturer != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    product.manufacturer!,
                    style: const TextStyle(
                      fontFamily: 'sans',
                      fontSize: 10,
                      color: Color(0xFF829083),
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'sans',
                          fontSize: 11,
                          color: Color(0xFF829083),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      product.isPurchasable
                          ? product.displayPrice
                          : 'PRICE PENDING',
                      style: const TextStyle(
                        fontFamily: 'sans',
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF284E3A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 34,
                  child: OutlinedButton.icon(
                    onPressed: product.isPurchasable
                        ? () => _addToCart(product)
                        : null,
                    icon: Icon(
                      product.isPurchasable ? Icons.add : Icons.info_outline,
                      size: 15,
                    ),
                    label: Text(
                      product.isPurchasable
                          ? 'ADD TO BAG'
                          : 'PRICE NOT VERIFIED',
                      style: const TextStyle(
                        fontFamily: 'sans',
                        fontSize: 9,
                        letterSpacing: .4,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF284E3A),
                      side: const BorderSide(color: Color(0xFFB9C2B5)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return NavigationBar(
      height: 68,
      selectedIndex: _selectedPage,
      onDestinationSelected: (index) => setState(() {
        _selectedPage = index;
        _showAdminPanel = false;
      }),
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFDCE6D8),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          label: 'Browse',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          label: 'Orders',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildOrdersPage() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          'YOUR ORDERS',
          style: TextStyle(
            color: Color(0xFF284E3A),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text('Track every order you have placed.'),
        const SizedBox(height: 22),
        if (_store.orders.isEmpty)
          const _EmptyPanel(
            icon: Icons.receipt_long_outlined,
            title: 'No orders yet',
            message: 'Your placed orders will appear here.',
          )
        else
          for (final order in _store.orders) _buildOrderCard(order),
      ],
    );
  }

  Widget _buildProfilePage() {
    final pendingCount = _store.orders
        .where((order) => order.status == OrderStatus.pending)
        .length;
    final inProgressCount = _store.orders
        .where(
          (order) =>
              order.status == OrderStatus.confirmed ||
              order.status == OrderStatus.preparing ||
              order.status == OrderStatus.shipped,
        )
        .length;
    final completedCount = _store.orders
        .where((order) => order.status == OrderStatus.delivered)
        .length;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          _showAdminPanel ? 'ADMIN PANEL' : 'YOUR ACCOUNT',
          style: const TextStyle(
            color: Color(0xFF284E3A),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Customer')),
            ButtonSegment(value: true, label: Text('Admin')),
          ],
          selected: {_showAdminPanel},
          onSelectionChanged: (selection) =>
              setState(() => _showAdminPanel = selection.first),
        ),
        const SizedBox(height: 20),
        if (!_showAdminPanel) ...[
          _buildCustomerSummary(),
          const SizedBox(height: 20),
          const Text(
            'RECENT ORDERS',
            style: TextStyle(
              color: Color(0xFF284E3A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          if (_store.orders.isEmpty)
            const _EmptyPanel(
              icon: Icons.shopping_bag_outlined,
              title: 'Welcome to Herbify',
              message: 'Your profile and order history will appear here after checkout.',
            )
          else
            for (final order in _store.orders.take(3)) _buildOrderCard(order),
        ] else ...[
          Row(
            children: [
              _buildAdminMetric('ORDERS', '${_store.orders.length}'),
              const SizedBox(width: 8),
              _buildAdminMetric('PENDING', '$pendingCount'),
              const SizedBox(width: 8),
              _buildAdminMetric('IN PROGRESS', '$inProgressCount'),
              const SizedBox(width: 8),
              _buildAdminMetric('DELIVERED', '$completedCount'),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'ORDER MANAGEMENT',
            style: TextStyle(
              color: Color(0xFF284E3A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _buildStatusFilter(null, 'All'),
              for (final status in OrderStatus.values)
                _buildStatusFilter(status, status.label),
            ],
          ),
          const SizedBox(height: 12),
          if (_store.orders.isEmpty)
            const _EmptyPanel(
              icon: Icons.inventory_2_outlined,
              title: 'No orders to manage',
              message: 'New customer orders will be listed here.',
            )
          else
            for (final order in _store.orders.where(
              (order) =>
                  _adminStatusFilter == null ||
                  order.status == _adminStatusFilter,
            ))
              _buildOrderCard(order, allowStatusChanges: true),
        ],
      ],
    );
  }

  Widget _buildCustomerSummary() {
    final latestOrder = _store.latestOrder;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE3EBD8),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFF284E3A),
            foregroundColor: Colors.white,
            child: Icon(Icons.person_outline),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  latestOrder?.customerName ?? 'Herbify customer',
                  style: const TextStyle(
                    color: Color(0xFF284E3A),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  latestOrder?.phone ??
                      'Complete checkout to add your details.',
                ),
                if (latestOrder != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Latest order ${latestOrder.number} · ${latestOrder.status.label}',
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminMetric(String label, String value) {
    return Expanded(
      child: Container(
        constraints: const BoxConstraints(minHeight: 78),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD9DED4)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilter(OrderStatus? status, String label) {
    return ChoiceChip(
      label: Text(label),
      selected: _adminStatusFilter == status,
      onSelected: (_) => setState(() => _adminStatusFilter = status),
    );
  }

  Widget _buildOrderCard(StoreOrder order, {bool allowStatusChanges = false}) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.number,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF284E3A),
                    ),
                  ),
                ),
                if (allowStatusChanges)
                  DropdownButton<OrderStatus>(
                    value: order.status,
                    underline: const SizedBox.shrink(),
                    onChanged: (status) {
                      if (status != null && status != order.status) {
                        _store.updateOrderStatus(order.number, status);
                      }
                    },
                    items: [order.status, ...order.status.allowedNextStatuses]
                        .map((status) {
                          return DropdownMenuItem(
                            value: status,
                            child: Text(status.label),
                          );
                        })
                        .toList(),
                  )
                else
                  Chip(label: Text(order.status.label)),
              ],
            ),
            Text('${order.customerName} · ${order.phone}'),
            const SizedBox(height: 8),
            for (final item in order.items)
              Text(
                '${item.quantity} × ${item.productName}  ·  Rs ${item.totalRupees}',
              ),
            const Divider(height: 20),
            Text('Deliver to: ${order.address}'),
            const SizedBox(height: 4),
            Text(
              '${order.paymentMethod.label}  ·  Total Rs ${order.totalRupees}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  void _showCart() {
    showDialog<void>(
      context: context,
      builder: (cartContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('Your bag'),
          content: SizedBox(
            width: 440,
            child: _store.cart.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Your bag is empty. Add a product to get started.',
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final entry in _store.cart.entries)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(_store.productById(entry.key).name),
                            subtitle: Text(
                              '${_store.productById(entry.key).displayPrice} each',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Remove one',
                                  onPressed: () {
                                    _store.changeQuantity(entry.key, -1);
                                    refresh(() {});
                                  },
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                                Text('${entry.value}'),
                                IconButton(
                                  tooltip: 'Add one',
                                  onPressed: () {
                                    _store.changeQuantity(entry.key, 1);
                                    refresh(() {});
                                  },
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                              ],
                            ),
                          ),
                        const Divider(),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Total  Rs $_cartTotal',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(cartContext),
              child: const Text('Continue shopping'),
            ),
            FilledButton(
              onPressed: _store.cart.isEmpty
                  ? null
                  : () => _showCheckout(cartContext),
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFavorites() {
    showDialog<void>(
      context: context,
      builder: (favoritesContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('Favourites'),
          content: SizedBox(
            width: 420,
            child: _store.favorites.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Save products with the heart button and they will appear here.',
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final product in _store.favorites.map(
                        _store.productById,
                      ))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(product.icon, color: product.color),
                          title: Text(product.name),
                          subtitle: Text(product.displayPrice),
                          trailing: Wrap(
                            spacing: 0,
                            children: [
                              IconButton(
                                tooltip: 'Remove favourite',
                                onPressed: () {
                                  _store.toggleFavorite(product.id);
                                  refresh(() {});
                                },
                                icon: const Icon(
                                  Icons.favorite,
                                  color: Color(0xFFD47B49),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Add to bag',
                                onPressed: () {
                                  _addToCart(product);
                                  refresh(() {});
                                },
                                icon: const Icon(Icons.add_shopping_cart),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(favoritesContext),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCheckout(BuildContext cartContext) async {
    final formKey = GlobalKey<FormState>();
    var customerName = '';
    var phone = '';
    var address = '';
    var paymentMethod = PaymentMethod.cashOnDelivery;

    await showDialog<void>(
      context: cartContext,
      builder: (checkoutContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('Delivery details'),
          content: SizedBox(
            width: 440,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Full name'),
                      validator: (value) =>
                          value == null ||
                              value.trim().length < 2 ||
                              value.trim().length > 100
                          ? 'Enter a name between 2 and 100 characters'
                          : null,
                      onSaved: (value) => customerName = value!.trim(),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone number',
                      ),
                      validator: (value) =>
                          value == null ||
                              !RegExp(r'^[0-9+()\-\s]{7,20}$')
                                  .hasMatch(value.trim())
                          ? 'Enter a valid phone number'
                          : null,
                      onSaved: (value) => phone = value!.trim(),
                    ),
                    TextFormField(
                      minLines: 2,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Delivery address',
                      ),
                      validator: (value) =>
                          value == null ||
                              value.trim().length < 8 ||
                              value.trim().length > 300
                          ? 'Enter an address between 8 and 300 characters'
                          : null,
                      onSaved: (value) => address = value!.trim(),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<PaymentMethod>(
                      initialValue: paymentMethod,
                      decoration: const InputDecoration(
                        labelText: 'Payment method',
                      ),
                      items: [
                        for (final method in PaymentMethod.values)
                          DropdownMenuItem(
                            value: method,
                            child: Text(method.label),
                          ),
                      ],
                      onChanged: (value) =>
                          refresh(() => paymentMethod = value ?? paymentMethod),
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Order total  Rs $_cartTotal',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(checkoutContext),
              child: const Text('Back'),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate() || _store.cart.isEmpty) {
                  return;
                }
                formKey.currentState!.save();
                _store.placeOrder(
                  customerName: customerName,
                  phone: phone,
                  address: address,
                  paymentMethod: paymentMethod,
                );
                setState(() {
                  _selectedPage = 3;
                  _showAdminPanel = false;
                });
                Navigator.pop(checkoutContext);
                Navigator.pop(cartContext);
              },
              child: const Text('Place order'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD9DED4)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          Icon(icon, size: 34, color: const Color(0xFF78966A)),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF284E3A),
            ),
          ),
          const SizedBox(height: 5),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
