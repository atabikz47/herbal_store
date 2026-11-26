import '../models/category.dart';
import '../models/assistant_chat.dart';
import '../models/assistant_reply.dart';
import '../models/product.dart';
import '../models/store_order.dart';
import '../models/store_settings.dart';
import '../models/user_profile.dart';

/// A user-facing error with a message that is safe to show in the UI.
class StoreException implements Exception {
  const StoreException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// One line of the bag sent to the server at checkout. Prices are NOT sent:
/// the database recalculates them so they cannot be tampered with.
class CheckoutLine {
  const CheckoutLine({required this.productId, required this.quantity});

  final String productId;
  final int quantity;

  Map<String, dynamic> toJson() => {
    'product_id': productId,
    'quantity': quantity,
  };
}

class CheckoutDetails {
  const CheckoutDetails({
    required this.customerName,
    required this.phone,
    required this.address,
    this.city = '',
    this.notes = '',
  });

  final String customerName;
  final String phone;
  final String address;
  final String city;
  final String notes;
}

/// Everything the customer app needs from the backend.
///
/// The app talks to this interface instead of Supabase directly, which keeps
/// the screens simple and lets the tests run without a network.
abstract class StoreApi {
  String? get currentUserId;
  String? get currentUserEmail;

  /// Emits the signed-in user's id (or null) whenever auth state changes.
  Stream<String?> get authUserChanges;

  Future<void> signIn({required String email, required String password});

  /// Returns `true` if the user is signed in straight away, `false` if
  /// Supabase sent a confirmation e-mail first.
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  });

  /// Starts Google sign-in / sign-up (same call for both: Supabase creates the
  /// account on first use). On the web the page redirects to Google and comes
  /// back signed in; on Android it opens the browser and returns through the
  /// `herbify://login-callback` link. Success is reported by [authUserChanges].
  Future<void> signInWithGoogle();

  Future<void> sendPasswordReset(String email);
  Future<void> signOut();

  Future<List<Category>> fetchCategories();
  Future<List<Product>> fetchProducts();
  Future<StoreSettings> fetchSettings();
  Future<AssistantReply> askAssistant({
    required String message,
    required List<AssistantMessage> history,
  });

  Future<UserProfile?> fetchProfile(String userId);
  Future<void> updateProfile(UserProfile profile);

  Future<Set<String>> fetchFavoriteIds(String userId);
  Future<void> addFavorite(String userId, String productId);
  Future<void> removeFavorite(String userId, String productId);

  Future<List<StoreOrder>> fetchMyOrders(String userId);
  Future<StoreOrder> placeOrder({
    required List<CheckoutLine> lines,
    required CheckoutDetails details,
  });
  Future<void> cancelOrder(String orderId);
}
