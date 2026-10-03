import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config.dart';
import 'services/demo_store_api.dart';
import 'services/store_api.dart';
import 'services/supabase_store_api.dart';
import 'state/cart_controller.dart';
import 'state/catalog_controller.dart';
import 'state/favorites_controller.dart';
import 'state/nav_controller.dart';
import 'state/orders_controller.dart';
import 'state/session_controller.dart';
import 'ui/screens/app_shell.dart';
import 'ui/theme.dart';

Future<StoreApi> _createStoreApi() async {
  if (!AppConfig.isConfigured) {
    return DemoStoreApi();
  }

  try {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      publishableKey: AppConfig.supabaseAnonKey,
    );
    return SupabaseStoreApi(Supabase.instance.client);
  } catch (_) {
    return DemoStoreApi();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final api = await _createStoreApi();
  runApp(HerbifyApp(api: api));
}

/// The customer storefront. Store management is not included in this app.
class HerbifyApp extends StatefulWidget {
  const HerbifyApp({super.key, required this.api, this.cartStorage});

  final StoreApi api;
  final CartStorage? cartStorage;

  @override
  State<HerbifyApp> createState() => _HerbifyAppState();
}

class _HerbifyAppState extends State<HerbifyApp> {
  late final CatalogController _catalog;
  late final SessionController _session;
  late final CartController _cart;
  late final FavoritesController _favorites;
  late final OrdersController _orders;
  late final NavController _nav;

  @override
  void initState() {
    super.initState();
    _catalog = CatalogController(widget.api)..load();
    _session = SessionController(widget.api);
    _cart = CartController(_catalog, storage: widget.cartStorage);
    _favorites = FavoritesController(widget.api, _session);
    _orders = OrdersController(widget.api, _session);
    _nav = NavController();
  }

  @override
  void dispose() {
    _orders.dispose();
    _favorites.dispose();
    _cart.dispose();
    _session.dispose();
    _catalog.dispose();
    _nav.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<StoreApi>.value(value: widget.api),
        ChangeNotifierProvider.value(value: _catalog),
        ChangeNotifierProvider.value(value: _session),
        ChangeNotifierProvider.value(value: _cart),
        ChangeNotifierProvider.value(value: _favorites),
        ChangeNotifierProvider.value(value: _orders),
        ChangeNotifierProvider.value(value: _nav),
      ],
      child: MaterialApp(
        title: 'Herbify',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const AppShell(),
      ),
    );
  }
}
