import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/store_api.dart';
import '../../state/session_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'checkout_screen.dart';

enum _AuthMode { signIn, signUp }

/// Sign in / create account. Customers only — there is no admin access here.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.reason});

  final String? reason;

  /// Opens the auth screen and resolves to `true` if the user is signed in
  /// when it closes.
  static Future<bool> open(BuildContext context, {String? reason}) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => AuthScreen(reason: reason),
      ),
    );
    return result ?? false;
  }

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _confirmEmail = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  _AuthMode _mode = _AuthMode.signIn;
  bool _busy = false;
  bool _obscure = true;
  bool _closed = false;
  late final SessionController _sessionController;

  @override
  void initState() {
    super.initState();
    // Google sign-in on Android returns through a deep link while this screen
    // is still open, so close it as soon as a session appears.
    _sessionController = context.read<SessionController>()
      ..addListener(_onSessionChanged);
  }

  void _onSessionChanged() {
    if (_sessionController.isSignedIn) _finish();
  }

  /// Closes the screen exactly once, reporting success.
  void _finish() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).pop(true);
  }

  Future<void> _google() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _sessionController.signInWithGoogle();
    } on StoreException catch (error) {
      if (mounted) showMessage(context, error.message, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _sessionController.removeListener(_onSessionChanged);
    _email.dispose();
    _confirmEmail.dispose();
    _password.dispose();
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  static final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  Future<void> _submit() async {
    if (_busy) return;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final session = context.read<SessionController>();
    setState(() => _busy = true);
    try {
      if (_mode == _AuthMode.signIn) {
        await session.signIn(email: _email.text, password: _password.text);
        _finish();
      } else {
        final signedIn = await session.signUp(
          email: _email.text.trim(),
          password: _password.text,
          fullName: _name.text,
          phone: _phone.text,
        );
        if (!mounted) return;
        if (signedIn) {
          _finish();
        } else {
          await showDialog<void>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              icon: const Icon(Icons.mark_email_read_outlined, size: 36),
              title: const Text('Confirm your email'),
              content: Text(
                'We sent a confirmation link to ${_email.text.trim()}. '
                'Open it, then come back and sign in.',
              ),
              actions: [
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
          if (mounted) {
            setState(() {
              _mode = _AuthMode.signIn;
              _password.clear();
            });
          }
        }
      }
    } on StoreException catch (error) {
      if (mounted) showMessage(context, error.message, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = _email.text.trim();
    if (!_emailPattern.hasMatch(email)) {
      showMessage(context, 'Enter your email above first.', isError: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await context.read<SessionController>().sendPasswordReset(email);
      if (mounted) {
        showMessage(context, 'Password reset link sent to $email.');
      }
    } on StoreException catch (error) {
      if (mounted) showMessage(context, error.message, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSignUp = _mode == _AuthMode.signUp;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(false),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(child: BrandMark()),
                      const SizedBox(height: 24),
                      Text(
                        isSignUp ? 'Create your account' : 'Welcome back',
                        textAlign: TextAlign.center,
                        style: displayStyle(size: 26),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.reason ??
                            (isSignUp
                                ? 'Save your details for faster checkout and track every order.'
                                : 'Sign in to check out, save favourites and track orders.'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.muted, height: 1.4),
                      ),
                      const SizedBox(height: 24),
                      SegmentedButton<_AuthMode>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(value: _AuthMode.signIn, label: Text('Sign in')),
                          ButtonSegment(value: _AuthMode.signUp, label: Text('Create account')),
                        ],
                        selected: {_mode},
                        onSelectionChanged: _busy
                            ? null
                            : (selection) => setState(() => _mode = selection.first),
                      ),
                      const SizedBox(height: 20),
                      if (isSignUp) ...[
                        TextFormField(
                          controller: _name,
                          enabled: !_busy,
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
                          enabled: !_busy,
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
                      ],
                      TextFormField(
                        controller: _email,
                        enabled: !_busy,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.mail_outline_rounded),
                        ),
                        validator: (value) => _emailPattern.hasMatch(value?.trim() ?? '')
                            ? null
                            : 'Enter a valid email address',
                      ),
                      if (isSignUp) ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _confirmEmail,
                          enabled: !_busy,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autocorrect: false,
                          decoration: const InputDecoration(
                            labelText: 'Confirm email',
                            prefixIcon: Icon(Icons.mark_email_read_outlined),
                          ),
                          validator: (value) {
                            final confirmation = value?.trim() ?? '';
                            if (!_emailPattern.hasMatch(confirmation)) {
                              return 'Enter a valid email address';
                            }
                            if (confirmation.toLowerCase() !=
                                _email.text.trim().toLowerCase()) {
                              return 'Email addresses do not match';
                            }
                            return null;
                          },
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _password,
                        enabled: !_busy,
                        obscureText: _obscure,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        autofillHints: [
                          isSignUp ? AutofillHints.newPassword : AutofillHints.password,
                        ],
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            tooltip: _obscure ? 'Show password' : 'Hide password',
                            onPressed: () => setState(() => _obscure = !_obscure),
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        validator: (value) {
                          final text = value ?? '';
                          if (text.isEmpty) return 'Enter your password';
                          if (isSignUp && text.length < 8) {
                            return 'Use at least 8 characters';
                          }
                          return null;
                        },
                      ),
                      if (!isSignUp)
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _busy ? null : _forgotPassword,
                            child: const Text('Forgot password?'),
                          ),
                        )
                      else
                        const SizedBox(height: 16),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: _busy ? null : _submit,
                        child: _busy
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  color: Colors.white,
                                ),
                              )
                            : Text(isSignUp ? 'Create account' : 'Sign in'),
                      ),
                      const SizedBox(height: 16),
                      const Row(
                        children: [
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'or',
                              style: TextStyle(color: AppColors.muted),
                            ),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: _busy ? null : _google,
                        icon: const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF4285F4),
                          ),
                        ),
                        label: Text(
                          isSignUp
                              ? 'Sign up with Google'
                              : 'Continue with Google',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
