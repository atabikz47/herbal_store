import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../services/store_api.dart';
import '../../state/session_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'checkout_screen.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _city;
  late final TextEditingController _address;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final profile = context.read<SessionController>().profile;
    _name = TextEditingController(text: profile?.fullName ?? '');
    _phone = TextEditingController(text: profile?.phone ?? '');
    _city = TextEditingController(text: profile?.city ?? '');
    _address = TextEditingController(text: profile?.address ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _city.dispose();
    _address.dispose();
    super.dispose();
  }

  // Optional fields: only validate when something was typed.
  String? _optional(String? value, String? Function(String?) validator) =>
      (value?.trim().isEmpty ?? true) ? null : validator(value);

  Future<void> _save() async {
    if (_saving) return;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final session = context.read<SessionController>();
    final userId = session.userId;
    if (userId == null) return;

    final base = session.profile ?? UserProfile(id: userId);
    setState(() => _saving = true);
    try {
      await session.saveProfile(
        base.copyWith(
          fullName: _name.text.trim(),
          phone: _phone.text.trim(),
          city: _city.text.trim(),
          address: _address.text.trim(),
        ),
      );
      if (!mounted) return;
      showMessage(context, 'Your details were saved.');
      Navigator.of(context).pop();
    } on StoreException catch (error) {
      if (mounted) showMessage(context, error.message, isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal details')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.page),
          children: [
            const Text(
              'These details are used to pre-fill checkout.',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _name,
              enabled: !_saving,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Full name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: CheckoutValidators.name,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              enabled: !_saving,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (value) => _optional(value, CheckoutValidators.phone),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _city,
              enabled: !_saving,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'City',
                prefixIcon: Icon(Icons.location_city_outlined),
              ),
              validator: (value) => _optional(value, CheckoutValidators.city),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _address,
              enabled: !_saving,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Delivery address',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.home_outlined),
              ),
              validator: (value) => _optional(value, CheckoutValidators.address),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
                    )
                  : const Text('Save details'),
            ),
          ],
        ),
      ),
    );
  }
}
