import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/category.dart';
import '../../state/catalog_controller.dart';
import '../../state/nav_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  String _query = '';
  ProductSort _sort = ProductSort.featured;
  int _handledRequest = -1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nav = Provider.of<NavController>(context);
    if (nav.shopRequest != _handledRequest) {
      _handledRequest = nav.shopRequest;
      final focus = nav.takeSearchFocusRequest();
      // A new "open shop" request from elsewhere resets the search.
      // Done after the frame so we never modify widgets mid-build.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_query.isNotEmpty) {
          _searchController.clear();
          setState(() => _query = '');
        }
        if (focus) _searchFocus.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _setQuery(String value) => setState(() => _query = value);

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final nav = context.watch<NavController>();

    final selectedId = nav.shopCategoryId;
    final selectedRoot = catalog.rootOf(selectedId);
    final subCategories = selectedRoot == null
        ? const <Category>[]
        : catalog.childrenOf(selectedRoot.id);
    final products = catalog.browse(
      categoryId: selectedId,
      query: _query,
      sort: _sort,
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.forest,
          onRefresh: catalog.load,
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.page, 16, AppSpacing.page, 12,
                  ),
                  child: Text('Shop', style: displayStyle(size: 28)),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
                  child: TextField(
                    controller: _searchController,
                    focusNode: _searchFocus,
                    textInputAction: TextInputAction.search,
                    onChanged: _setQuery,
                    decoration: InputDecoration(
                      hintText: 'Search products',
                      prefixIcon: const Icon(Icons.search_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: const BorderSide(color: AppColors.forest),
                      ),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                _setQuery('');
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: _ChipRow(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.page, 14, AppSpacing.page, 0),
                  items: [
                    (null, 'All'),
                    for (final category in catalog.topLevelCategories)
                      (category.id, category.name),
                  ],
                  selected: selectedRoot?.id,
                  onSelected: nav.selectShopCategory,
                ),
              ),
              if (selectedRoot != null && subCategories.isNotEmpty)
                SliverToBoxAdapter(
                  child: _ChipRow(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 0),
                    small: true,
                    items: [
                      (selectedRoot.id, 'All ${selectedRoot.name.toLowerCase()}'),
                      for (final sub in subCategories) (sub.id, sub.name),
                    ],
                    selected: selectedId,
                    onSelected: nav.selectShopCategory,
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.page, 14, 8, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          catalog.hasLoaded
                              ? '${products.length} '
                                    '${products.length == 1 ? 'product' : 'products'}'
                              : '',
                          style: const TextStyle(color: AppColors.muted),
                        ),
                      ),
                      PopupMenuButton<ProductSort>(
                        tooltip: 'Sort',
                        initialValue: _sort,
                        onSelected: (sort) => setState(() => _sort = sort),
                        itemBuilder: (context) => [
                          for (final sort in ProductSort.values)
                            PopupMenuItem(value: sort, child: Text(sort.label)),
                        ],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.swap_vert_rounded, size: 18),
                              const SizedBox(width: 4),
                              Text(
                                _sort.label,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!catalog.hasLoaded && catalog.isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (!catalog.hasLoaded && catalog.error != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ErrorRetry(message: catalog.error!, onRetry: catalog.load),
                )
              else if (products.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No products found',
                    message: _query.isNotEmpty
                        ? 'Nothing matches “$_query”. Try a different word.'
                        : 'There are no products in this category yet.',
                    actionLabel: 'Show all products',
                    onAction: () {
                      _searchController.clear();
                      _setQuery('');
                      nav.selectShopCategory(null);
                    },
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.page, 6, AppSpacing.page, 28),
                  sliver: SliverGrid(
                    gridDelegate: productGridDelegate,
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => ProductCard(product: products[index]),
                      childCount: products.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.padding,
    this.small = false,
  });

  final List<(String?, String)> items;
  final String? selected;
  final ValueChanged<String?> onSelected;
  final EdgeInsets padding;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: small ? 40 : 44,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final (id, label) = items[index];
          final isSelected = id == selected;
          return ChoiceChip(
            label: Text(label),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => onSelected(id),
            visualDensity: small ? VisualDensity.compact : null,
            selectedColor: small ? AppColors.sage : AppColors.forest,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: isSelected
                  ? (small ? AppColors.sageDeep : AppColors.forest)
                  : AppColors.line,
            ),
            labelStyle: TextStyle(
              fontSize: small ? 12.5 : 13.5,
              fontWeight: FontWeight.w600,
              color: isSelected && !small ? Colors.white : AppColors.ink,
            ),
          );
        },
      ),
    );
  }
}
