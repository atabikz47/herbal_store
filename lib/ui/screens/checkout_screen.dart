import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/store_api.dart';
import '../../state/cart_controller.dart';
import '../../state/catalog_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/session_controller.dart';
import '../../utils/format.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'order_success_screen.dart';

/// Same rules as the `orders` table constraints in the database.
class CheckoutValidators {
  const CheckoutValidators._();

  static final phonePattern = RegExp(r'^[0-9+()\- ]{7,20}$');

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 2) return 'Please enter your full name';
    if (text.length > 100) return 'Name is too long';
    return null;
  }

  static String? phone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter your phone number';
    if (!phonePattern.hasMatch(text)) {
      return 'Enter a valid phone number, e.g. 0300 1234567';
    }
    return null;
  }

  static String? address(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 8) return 'Please enter your full delivery address';
    if (text.length > 300) return 'Address is too long';
    return null;
  }

  static String? city(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter your city';
    if (text.length > 60) return 'City name is too long';
    return null;
  }

  static String? notes(String? value) =>
      (value?.trim().length ?? 0) > 500 ? 'Keep notes under 500 characters' : null;
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _notes = TextEditingController();
  bool _submitting = false;
  bool _prefilled = false;

  late final SessionController _session;

  @override
  void initState() {
    super.initState();
    _session = context.read<SessionController>();
    _session.addListener(_prefillFromProfile);
    _prefillFromProfile();
    if (_session.profile == null && _session.isSignedIn) {
      // Load the saved address after the first frame (never during build).
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _session.profile == null && !_session.isLoadingProfile) {
          _session.refreshProfile();
        }
      });
    }
  }

  /// Fills the form with the customer's saved details (only empty fields).
  void _prefillFromProfile() {
    if (_prefilled) return;
    final profile = _session.profile;
    if (profile == null) return;
    _prefilled = true;
    if (_name.text.isEmpty) _name.text = profile.fullName;
    if (_phone.text.isEmpty) _phone.text = profile.phone;
    if (_address.text.isEmpty) _address.text = profile.address;
    if (_city.text.isEmpty) _city.text = profile.city;
  }

  @override
  void dispose() {
    _session.removeListener(_prefillFromProfile);
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _city.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final cart = context.read<CartController>();
    final orders = context.read<OrdersController>();
    final catalog = context.read<CatalogController>();
    final session = _session;
    final lines = cart.toCheckoutLines();
    if (lines.isEmpty) {
      showMessage(context, 'Your bag is empty.', isError: true);
      return;
    }

    setState(() => _submitting = true);
    try {
      final order = await orders.place(
        lines: lines,
        details: CheckoutDetails(
          customerName: _name.text,
          phone: _phone.text,
          address: _address.text,
          city: _city.text,
          notes: _notes.text,
        ),
      );
      cart.clear();
      // Refresh stock levels and the saved address in the background.
      catalog.load();
      session.refreshProfile();
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => OrderSuccessScreen(order: order)),
      );
    } on StoreException catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      showMessage(context, error.message, isError: true);
      // Prices or stock may have changed — reload so the bag is accurate.
      catalog.load();
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      showMessage(context, 'Could not place your order. Please try again.', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final lines = cart.availableLines;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 24),
          children: [
            Text('Delivery details', style: displayStyle(size: 19)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              enabled: !_submitting,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              decoration: const InputDecoration(
                labelText: 'Full name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: CheckoutValidators.name,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              enabled: !_submitting,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              decoration: const InputDecoration(
                labelText: 'Phone number',
                hintText: '0300 1234567',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: CheckoutValidators.phone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _city,
              enabled: !_submitting,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.addressCity],
              decoration: const InputDecoration(
                labelText: 'City',
                prefixIcon: Icon(Icons.location_city_outlined),
              ),
              validator: CheckoutValidators.city,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _address,
              enabled: !_submitting,
              minLines: 2,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              autofillHints: const [AutofillHints.fullStreetAddress],
              decoration: const InputDecoration(
                labelText: 'Full address',
                hintText: 'House, street, area',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.home_outlined),
              ),
              validator: CheckoutValidators.address,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              enabled: !_submitting,
              minLines: 1,
              maxLines: 3,
              maxLength: 500,
              decoration: const InputDecoration(
                labelText: 'Order notes (optional)',
                hintText: 'Landmark, preferred delivery time…',
                prefixIcon: Icon(Icons.sticky_note_2_outlined),
              ),
              validator: CheckoutValidators.notes,
            ),
            const SizedBox(height: 12),
            Text('Payment', style: displayStyle(size: 19)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radius),
                border: Border.all(color: AppColors.forest, width: 1.4),
              ),
              child: const Row(
                children: [
                  Icon(Icons.payments_outlined, color: AppColors.forest),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cash on delivery',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Pay in cash when your order arrives.',
                          style: TextStyle(color: AppColors.muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.check_circle_rounded, color: AppColors.forest),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Order summary', style: displayStyle(size: 19)),
            const SizedBox(height: 12),
            Panel(
              child: Column(
                children: [
                  for (final line in lines)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 32,
                            child: Text(
                              '${line.quantity}×',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              line.product!.packSize.isEmpty
                                  ? line.product!.name
                                  : '${line.product!.name} (${line.product!.packSize})',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(formatRupees(line.lineTotal)),
                        ],
                      ),
                    ),
                  const Divider(height: 20),
                  SummaryRow(label: 'Subtotal', value: formatRupees(cart.subtotal)),
                  SummaryRow(
                    label: 'Delivery',
                    value: cart.deliveryFee == 0 ? 'Free' : formatRupees(cart.deliveryFee),
                    valueColor: cart.deliveryFee == 0 ? AppColors.success : null,
                  ),
                  const Divider(height: 20),
                  SummaryRow(
                    label: 'Total to pay',
                    value: formatRupees(cart.total),
                    emphasize: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Final prices are confirmed by the store when your order is placed.',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 12, AppSpacing.page, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: FilledButton(
            onPressed: _submitting || lines.isEmpty ? null : _placeOrder,
            child: _submitting
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
                  )
                : Text('Place order · ${formatRupees(cart.total)}'),
          ),
        ),
      ),
    );
  }
}
