/// The single row in `store_settings`, edited from the admin panel.
class StoreSettings {
  const StoreSettings({
    this.storeName = 'Herbify',
    this.announcement = '',
    this.contactPhone = '',
    this.deliveryFee = 200,
    this.freeDeliveryThreshold,
    this.acceptingOrders = true,
  });

  factory StoreSettings.fromMap(Map<String, dynamic> map) {
    return StoreSettings(
      storeName: (map['store_name'] as String?) ?? 'Herbify',
      announcement: (map['announcement'] as String?) ?? '',
      contactPhone: (map['contact_phone'] as String?) ?? '',
      deliveryFee: (map['delivery_fee'] as num?)?.toInt() ?? 0,
      freeDeliveryThreshold: (map['free_delivery_threshold'] as num?)?.toInt(),
      acceptingOrders: (map['accepting_orders'] as bool?) ?? true,
    );
  }

  final String storeName;
  final String announcement;
  final String contactPhone;
  final int deliveryFee;
  final int? freeDeliveryThreshold;
  final bool acceptingOrders;

  /// Mirrors the calculation in the `place_order` database function.
  int deliveryFeeFor(int subtotal) {
    if (subtotal <= 0) return 0;
    final threshold = freeDeliveryThreshold;
    if (threshold != null && subtotal >= threshold) return 0;
    return deliveryFee;
  }
}
