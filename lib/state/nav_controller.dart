import 'package:flutter/foundation.dart';

enum AppTab { home, shop, bag, orders, account }

/// Bottom-navigation state, so any screen can jump to another tab
/// (e.g. tapping a category on Home opens Shop filtered to it).
class NavController extends ChangeNotifier {
  AppTab _tab = AppTab.home;
  String? _shopCategoryId;
  int _shopRequest = 0;
  bool _focusShopSearch = false;

  AppTab get tab => _tab;
  String? get shopCategoryId => _shopCategoryId;

  /// Changes every time [openShop] is called, so the Shop screen knows to
  /// reset its search box.
  int get shopRequest => _shopRequest;

  void goTo(AppTab tab) {
    if (_tab == tab) return;
    _tab = tab;
    notifyListeners();
  }

  /// True once after [openShop] was called with `focusSearch: true`.
  bool takeSearchFocusRequest() {
    final value = _focusShopSearch;
    _focusShopSearch = false;
    return value;
  }

  void openShop({String? categoryId, bool focusSearch = false}) {
    _shopCategoryId = categoryId;
    _focusShopSearch = focusSearch;
    _shopRequest++;
    _tab = AppTab.shop;
    notifyListeners();
  }

  void selectShopCategory(String? categoryId) {
    if (_shopCategoryId == categoryId) return;
    _shopCategoryId = categoryId;
    notifyListeners();
  }
}
