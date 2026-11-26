import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/category.dart';
import '../models/assistant_chat.dart';
import '../models/assistant_reply.dart';
import '../models/product.dart';
import '../models/store_order.dart';
import '../models/store_settings.dart';
import '../models/user_profile.dart';
import 'store_api.dart';

/// [StoreApi] backed by your Supabase project.
class SupabaseStoreApi implements StoreApi {
  SupabaseStoreApi(this._client);

  final SupabaseClient _client;

  @override
  String? get currentUserId => _client.auth.currentUser?.id;

  @override
  String? get currentUserEmail => _client.auth.currentUser?.email;

  @override
  Stream<String?> get authUserChanges =>
      _client.auth.onAuthStateChange.map((state) => state.session?.user.id);

  // ---------------------------------------------------------------- auth

  @override
  Future<void> signIn({required String email, required String password}) =>
      _guard(() async {
        await _client.auth.signInWithPassword(
          email: email.trim(),
          password: password,
        );
      });

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) => _guard(() async {
    final response = await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'full_name': fullName.trim(), 'phone': phone.trim()},
    );
    return response.session != null;
  });

  /// Deep link the Android app listens for (see AndroidManifest.xml). It must
  /// also be listed under Supabase → Authentication → URL Configuration.
  static const mobileRedirect = 'herbify://login-callback';

  @override
  Future<void> signInWithGoogle() => _guard(() async {
    await _client.auth.signInWithOAuth(
      OAuthProvider.google,
      // Web: come back to the page we are on. Mobile: come back via deep link.
      redirectTo: kIsWeb ? Uri.base.origin : mobileRedirect,
      authScreenLaunchMode:
          kIsWeb ? LaunchMode.platformDefault : LaunchMode.externalApplication,
    );
  });

  @override
  Future<void> sendPasswordReset(String email) =>
      _guard(() => _client.auth.resetPasswordForEmail(email.trim()));

  @override
  Future<void> signOut() => _guard(() => _client.auth.signOut());

  // ------------------------------------------------------------- catalog

  @override
  Future<List<Category>> fetchCategories() => _guard(() async {
    final rows = await _client
        .from('categories')
        .select('id, name, parent_id, sort_order')
        .eq('is_active', true)
        .order('sort_order', ascending: true)
        .order('name', ascending: true);
    return rows.map(Category.fromMap).toList(growable: false);
  });

  @override
  Future<List<Product>> fetchProducts() => _guard(() async {
    final rows = await _client
        .from('products')
        .select(
          'id, slug, name, description, pack_size, category_id, price, '
          'compare_at_price, stock, manufacturer, image_url, is_featured, '
          'sort_order',
        )
        .eq('is_active', true)
        .order('sort_order', ascending: true)
        .order('name', ascending: true);
    return rows.map(Product.fromMap).toList(growable: false);
  });

  @override
  Future<StoreSettings> fetchSettings() => _guard(() async {
    final row = await _client
        .from('store_settings')
        .select()
        .eq('id', 1)
        .maybeSingle();
    return row == null ? const StoreSettings() : StoreSettings.fromMap(row);
  });

  @override
  Future<AssistantReply> askAssistant({
    required String message,
    required List<AssistantMessage> history,
  }) => _guard(() async {
    final response = await _client.functions.invoke(
      'herbal-assistant',
      body: {
        'message': message,
        'history': [
          for (final item in history)
            {
              'role': item.isUser ? 'user' : 'assistant',
              'content': item.content,
            },
        ],
      },
    );
    if (response.data is! Map<String, dynamic>) {
      throw const StoreException(
        'The assistant returned an invalid response. Please try again.',
      );
    }
    try {
      return AssistantReply.fromMap(response.data as Map<String, dynamic>);
    } on FormatException {
      throw const StoreException(
        'The assistant returned an invalid response. Please try again.',
      );
    } on TypeError {
      throw const StoreException(
        'The assistant returned an invalid response. Please try again.',
      );
    } on Object catch (error) {
      if (error is StoreException) rethrow;
      throw const StoreException(
        'The assistant reply could not be read. Please try again.',
      );
    }
  });

  // ------------------------------------------------------------- profile

  @override
  Future<UserProfile?> fetchProfile(String userId) => _guard(() async {
    final row = await _client
        .from('profiles')
        .select('id, full_name, phone, address, city')
        .eq('id', userId)
        .maybeSingle();
    return row == null ? null : UserProfile.fromMap(row);
  });

  @override
  Future<void> updateProfile(UserProfile profile) => _guard(() async {
    await _client
        .from('profiles')
        .update({
          'full_name': profile.fullName.trim(),
          'phone': profile.phone.trim(),
          'address': profile.address.trim(),
          'city': profile.city.trim(),
        })
        .eq('id', profile.id);
  });

  // ----------------------------------------------------------- favourites

  @override
  Future<Set<String>> fetchFavoriteIds(String userId) => _guard(() async {
    final rows = await _client
        .from('favorites')
        .select('product_id')
        .eq('user_id', userId);
    return rows.map((row) => row['product_id'] as String).toSet();
  });

  @override
  Future<void> addFavorite(String userId, String productId) => _guard(() async {
    await _client.from('favorites').upsert({
      'user_id': userId,
      'product_id': productId,
    }, ignoreDuplicates: true);
  });

  @override
  Future<void> removeFavorite(String userId, String productId) =>
      _guard(() async {
        await _client
            .from('favorites')
            .delete()
            .eq('user_id', userId)
            .eq('product_id', productId);
      });

  // --------------------------------------------------------------- orders

  static const _orderColumns =
      'id, order_number, status, customer_name, phone, address, city, notes, '
      'subtotal, delivery_fee, total, created_at, '
      'order_items(product_id, product_name, pack_size, unit_price, quantity, line_total)';

  @override
  Future<List<StoreOrder>> fetchMyOrders(String userId) => _guard(() async {
    final rows = await _client
        .from('orders')
        .select(_orderColumns)
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(100);
    return rows.map(StoreOrder.fromMap).toList(growable: false);
  });

  @override
  Future<StoreOrder> placeOrder({
    required List<CheckoutLine> lines,
    required CheckoutDetails details,
  }) => _guard(() async {
    final result = await _client.rpc(
      'place_order',
      params: {
        'p_items': lines.map((line) => line.toJson()).toList(),
        'p_customer_name': details.customerName.trim(),
        'p_phone': details.phone.trim(),
        'p_address': details.address.trim(),
        'p_city': details.city.trim(),
        'p_notes': details.notes.trim(),
        'p_payment_method': 'cod',
      },
    );
    final orderId = _extractId(result);
    final row = await _client
        .from('orders')
        .select(_orderColumns)
        .eq('id', orderId)
        .single();
    return StoreOrder.fromMap(row);
  });

  @override
  Future<void> cancelOrder(String orderId) => _guard(() async {
    await _client.rpc('cancel_my_order', params: {'p_order_id': orderId});
  });

  // -------------------------------------------------------------- helpers

  static String _extractId(Object? result) {
    if (result is Map && result['id'] is String) return result['id'] as String;
    if (result is List && result.isNotEmpty && result.first is Map) {
      final id = (result.first as Map)['id'];
      if (id is String) return id;
    }
    throw const StoreException('Order was placed but could not be loaded.');
  }

  /// Converts Supabase/network errors into readable [StoreException]s.
  static Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on StoreException {
      rethrow;
    } on AuthException catch (error) {
      throw StoreException(_friendlyAuthMessage(error.message));
    } on PostgrestException catch (error) {
      throw StoreException(_friendlyDbMessage(error));
    } on FunctionException catch (error) {
      final details = error.details;
      final message = details is Map
          ? details['error'] ?? details['message']
          : details;
      final detail = message is String && message.trim().isNotEmpty
          ? message.trim().substring(
              0,
              message.trim().length > 300 ? 300 : message.trim().length,
            )
          : null;
      if (error.status == 0) {
        throw StoreException(
          detail == null
              ? 'Could not connect to the assistant. Check your internet '
                    'connection and try again.'
              : 'Could not connect to the assistant: $detail',
        );
      }
      throw StoreException(
        detail == null
            ? 'The assistant service returned an error '
                  '(HTTP ${error.status}). Please try again.'
            : 'Assistant error (HTTP ${error.status}): $detail',
      );
    } on FormatException {
      throw const StoreException(
        'The server returned an invalid response. Please try again.',
      );
    } catch (error) {
      final text = error.toString();
      if (text.contains('SocketException') ||
          text.contains('ClientException') ||
          text.contains('Failed host lookup') ||
          text.contains('XMLHttpRequest')) {
        throw const StoreException(
          'No internet connection. Please check your network and try again.',
        );
      }
      throw const StoreException('Something went wrong. Please try again.');
    }
  }

  static String _friendlyAuthMessage(String message) {
    final lower = message.toLowerCase();
    if (lower.contains('invalid login')) {
      return 'Incorrect email or password.';
    }
    if (lower.contains('email not confirmed')) {
      return 'Please confirm your email first — check your inbox.';
    }
    if (lower.contains('already registered')) {
      return 'An account with this email already exists. Try signing in.';
    }
    return message;
  }

  static String _friendlyDbMessage(PostgrestException error) {
    // Messages raised by our own database functions are already friendly.
    if (error.code == 'P0001') return error.message;
    if (error.code == '23514') {
      return 'Some of the details you entered are not valid.';
    }
    if (error.code == '42501') {
      return 'You do not have permission to do that.';
    }
    return error.message.isEmpty
        ? 'Something went wrong. Please try again.'
        : error.message;
  }
}
