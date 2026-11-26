import 'dart:async';

import 'package:herbal_store/models/category.dart';
import 'package:herbal_store/models/assistant_chat.dart';
import 'package:herbal_store/models/assistant_reply.dart';
import 'package:herbal_store/models/product.dart';
import 'package:herbal_store/models/store_order.dart';
import 'package:herbal_store/models/store_settings.dart';
import 'package:herbal_store/models/user_profile.dart';
import 'package:herbal_store/services/store_api.dart';

const testCategories = [
  Category(id: 'herbs', name: 'Herbs', sortOrder: 1),
  Category(id: 'premium-products', name: 'Premium Products', sortOrder: 2),
  Category(id: 'medicines', name: 'Medicines', sortOrder: 3),
  Category(id: 'stomach-care', name: 'Stomach Care', parentId: 'medicines'),
];

const testProducts = [
  Product(
    id: 'p-aamla',
    slug: 'aamla-indian',
    name: 'Aamla Indian',
    categoryId: 'herbs',
    packSize: '100g',
    price: 200,
    sortOrder: 1,
  ),
  Product(
    id: 'p-chia',
    slug: 'chia-seeds',
    name: 'Chia Seeds',
    categoryId: 'herbs',
    packSize: '250gm',
    price: 800,
    stock: 3,
    sortOrder: 2,
  ),
  Product(
    id: 'p-honey',
    slug: 'honey-bari',
    name: 'Honey Bari',
    categoryId: 'premium-products',
    packSize: '250gm',
    price: 2000,
    compareAtPrice: 2500,
    isFeatured: true,
    sortOrder: 3,
  ),
  Product(
    id: 'p-jalinus',
    slug: 'stomach-jawarish-jalinus-125',
    name: 'Jawarish Jalinus',
    categoryId: 'stomach-care',
    packSize: '125gm',
    manufacturer: 'Ajmal Dawakhana',
    sortOrder: 4,
  ),
  Product(
    id: 'p-soldout',
    slug: 'sundh',
    name: 'Sundh',
    categoryId: 'herbs',
    price: 240,
    stock: 0,
    sortOrder: 5,
  ),
];

const assistantTestProduct = Product(
  id: 'assistant-test-product',
  slug: 'assistant-test-product',
  name: 'Assistant test product',
  categoryId: 'herbs',
  description: 'Test store benefit and usage.',
  price: 350,
  stock: 1,
);

/// In-memory [StoreApi] used by tests — no network required.
class FakeStoreApi implements StoreApi {
  FakeStoreApi({
    this.products = testProducts,
    this.settings = const StoreSettings(
      deliveryFee: 200,
      freeDeliveryThreshold: 3000,
    ),
  });

  List<Product> products;
  StoreSettings settings;
  final _auth = StreamController<String?>.broadcast();
  String? _userId;
  String? _email;
  final Set<String> favorites = {};
  final List<StoreOrder> orders = [];
  List<CheckoutLine>? lastCheckout;
  String? failCheckoutWith;
  int signUpCalls = 0;
  int _orderNumber = 1000;

  @override
  String? get currentUserId => _userId;

  @override
  String? get currentUserEmail => _email;

  @override
  Stream<String?> get authUserChanges => _auth.stream;

  @override
  Future<void> signIn({required String email, required String password}) async {
    if (password != 'correct-password') {
      throw const StoreException('Incorrect email or password.');
    }
    _userId = 'user-1';
    _email = email;
    _auth.add(_userId);
  }

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    signUpCalls++;
    _userId = 'user-1';
    _email = email;
    _auth.add(_userId);
    return true;
  }

  @override
  Future<void> signInWithGoogle() async {
    _userId = 'user-1';
    _email = 'google.user@example.com';
    _auth.add(_userId);
  }

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> signOut() async {
    _userId = null;
    _email = null;
    _auth.add(null);
  }

  @override
  Future<List<Category>> fetchCategories() async => testCategories;

  @override
  Future<List<Product>> fetchProducts() async => products;

  @override
  Future<StoreSettings> fetchSettings() async => settings;

  @override
  Future<AssistantReply> askAssistant({
    required String message,
    required List<AssistantMessage> history,
  }) async => const AssistantReply(
    message: 'I can help you find store products using their listed details.',
    recommendations: [
      AssistantRecommendation(
        product: assistantTestProduct,
        evidence: 'Test store benefit and usage.',
      ),
    ],
  );

  @override
  Future<UserProfile?> fetchProfile(String userId) async =>
      UserProfile(id: userId, fullName: 'Ali Customer', phone: '03001234567');

  @override
  Future<void> updateProfile(UserProfile profile) async {}

  @override
  Future<Set<String>> fetchFavoriteIds(String userId) async => {...favorites};

  @override
  Future<void> addFavorite(String userId, String productId) async {
    favorites.add(productId);
  }

  @override
  Future<void> removeFavorite(String userId, String productId) async {
    favorites.remove(productId);
  }

  @override
  Future<List<StoreOrder>> fetchMyOrders(String userId) async => [...orders];

  @override
  Future<StoreOrder> placeOrder({
    required List<CheckoutLine> lines,
    required CheckoutDetails details,
  }) async {
    if (failCheckoutWith != null) throw StoreException(failCheckoutWith!);
    lastCheckout = lines;
    final items = [
      for (final line in lines)
        () {
          final product = products.firstWhere((p) => p.id == line.productId);
          return OrderItem(
            productId: product.id,
            productName: product.name,
            unitPrice: product.price!,
            quantity: line.quantity,
            lineTotal: product.price! * line.quantity,
          );
        }(),
    ];
    final subtotal = items.fold(0, (sum, item) => sum + item.lineTotal);
    final fee = settings.deliveryFeeFor(subtotal);
    final order = StoreOrder(
      id: 'order-${orders.length + 1}',
      orderNumber: 'HF-${++_orderNumber}',
      status: OrderStatus.pending,
      customerName: details.customerName,
      phone: details.phone,
      address: details.address,
      city: details.city,
      subtotal: subtotal,
      deliveryFee: fee,
      total: subtotal + fee,
      createdAt: DateTime(2026, 10, 2, 14, 5),
      items: items,
    );
    orders.insert(0, order);
    return order;
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    final index = orders.indexWhere((order) => order.id == orderId);
    final order = orders[index];
    orders[index] = StoreOrder(
      id: order.id,
      orderNumber: order.orderNumber,
      status: OrderStatus.cancelled,
      customerName: order.customerName,
      phone: order.phone,
      address: order.address,
      subtotal: order.subtotal,
      deliveryFee: order.deliveryFee,
      total: order.total,
      createdAt: order.createdAt,
      items: order.items,
    );
  }

  void dispose() => _auth.close();
}
