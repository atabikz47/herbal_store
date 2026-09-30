import 'package:flutter/material.dart';

enum ProductCategory {
  herbs('HERBS'),
  packedItems('PACKED ITEMS'),
  premiumProducts('PREMIUM PRODUCTS'),
  stomachCare('STOMACH CARE MEDICINE'),
  digestiveCare('DIGESTIVE CARE MEDICINE'),
  liverCare('LIVER CARE MEDICINE'),
  brainCare('BRAIN CARE MEDICINE'),
  jointCare('JOINTS CARE MEDICINE');

  const ProductCategory(this.label);

  final String label;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.priceRupees,
    required this.detail,
    required this.icon,
    required this.color,
    this.priceUnit,
    this.imageUrl,
    this.imageSourceUrl,
    this.priceSourceUrl,
    this.manufacturer,
  }) : assert(id != ''),
       assert(name != ''),
       assert(priceRupees == null || priceRupees >= 0);

  final String id;
  final String name;
  final ProductCategory category;
  final int? priceRupees;
  final String detail;
  final IconData icon;
  final Color color;
  final String? priceUnit;
  final String? imageUrl;
  final String? imageSourceUrl;
  final String? priceSourceUrl;
  final String? manufacturer;

  bool get isPurchasable => priceRupees != null;

  String get displayPrice => priceRupees == null
      ? 'Price pending verification'
      : 'Rs $priceRupees${priceUnit == null ? '' : '/$priceUnit'}';

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
