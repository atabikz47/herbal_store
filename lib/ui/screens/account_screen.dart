import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../services/store_api.dart';
import '../../state/favorites_controller.dart';
import '../../state/nav_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/session_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'auth_screen.dart';
import 'edit_profile_screen.dart';
import 'favorites_screen.dart';

/// Customer account page. There is intentionally NO admin switch here —
/// the store is managed from the separate, secured admin panel.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: session.isSignedIn
          ? const _SignedInAccount()
          : const _SignedOutAccount(),
    );
  }
}

class _SignedOutAccount extends StatelessWidget {
  const _SignedOutAccount();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.page),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppColors.forest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandMark(light: true),
              const SizedBox(height: 18),
              Text(
                'Your herbal wellness, organised',
                style: displayStyle(size: 22, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Create an account to check out faster, save favourites '
                'and track your deliveries.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.forest,
                ),
                onPressed: () => AuthScreen.open(context),
                child: const Text('Sign in or create account'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _AboutUsSection(),
      ],
    );
  }
}

class _SignedInAccount extends StatelessWidget {
  const _SignedInAccount();

  Future<void> _signOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('Your bag will stay saved on this device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Stay signed in'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await context.read<SessionController>().signOut();
      if (context.mounted) context.read<NavController>().goTo(AppTab.home);
    } on StoreException catch (error) {
      if (context.mounted) showMessage(context, error.message, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final orders = context.watch<OrdersController>();
    final favoritesCount = context.select<FavoritesController, int>(
      (favorites) => favorites.ids.length,
    );
    final profile = session.profile;
    final initials = profile?.initials ?? '';
    final addressLine = [
      profile?.address ?? '',
      profile?.city ?? '',
    ].where((part) => part.trim().isNotEmpty).join(', ');
    final phone = profile?.phone ?? '';

    return RefreshIndicator(
      color: AppColors.forest,
      onRefresh: () async {
        await Future.wait([session.refreshProfile(), orders.load()]);
      },
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.page),
        children: [
          Panel(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.forest,
                  foregroundColor: Colors.white,
                  child: initials.isEmpty
                      ? const Icon(Icons.person_rounded, size: 30)
                      : Text(
                          initials,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(session.displayName, style: displayStyle(size: 20)),
                      const SizedBox(height: 2),
                      Text(
                        session.email ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.muted),
                      ),
                      if (phone.isNotEmpty)
                        Text(
                          phone,
                          style: const TextStyle(color: AppColors.muted),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _StatTile(label: 'Orders', value: '${orders.orders.length}'),
              const SizedBox(width: 10),
              _StatTile(
                label: 'In progress',
                value: '${orders.activeOrders.length}',
              ),
              const SizedBox(width: 10),
              _StatTile(label: 'Favourites', value: '$favoritesCount'),
            ],
          ),
          const SizedBox(height: 20),
          Panel(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _MenuTile(
                  icon: Icons.badge_outlined,
                  title: 'Personal details',
                  subtitle: addressLine.isEmpty
                      ? 'Add your delivery address'
                      : addressLine,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const EditProfileScreen(),
                    ),
                  ),
                ),
                const Divider(indent: 64),
                _MenuTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'My orders',
                  subtitle: 'Track deliveries and order history',
                  onTap: () =>
                      context.read<NavController>().goTo(AppTab.orders),
                ),
                const Divider(indent: 64),
                _MenuTile(
                  icon: Icons.favorite_border_rounded,
                  title: 'Favourites',
                  subtitle: 'Products you saved',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const FavoritesScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _AboutUsSection(),
          const SizedBox(height: 12),
          Panel(
            padding: EdgeInsets.zero,
            child: _MenuTile(
              icon: Icons.logout_rounded,
              title: 'Sign out',
              color: AppColors.danger,
              onTap: () => _signOut(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutUsSection extends StatelessWidget {
  const _AboutUsSection();

  @override
  Widget build(BuildContext context) {
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About Us', style: displayStyle(size: 21)),
          const SizedBox(height: 10),
          const Text(
            'Welcome to our Herbal Store a platform created to make quality '
            'herbal products and traditional wellness solutions more accessible.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 10),
          const Text(
            'We offer a carefully selected range of herbal products along '
            'with useful information about their uses and benefits. Our goal '
            'is to provide customers with a simple, convenient, and '
            'trustworthy way to explore and purchase herbal products.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 10),
          const Text(
            'We believe in combining traditional herbal knowledge with '
            'modern technology to create a better wellness experience for '
            'everyone.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 20),
          Text('Meet the Founder', style: displayStyle(size: 18)),
          const SizedBox(height: 8),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Atabik Zahid',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: ' — Founder'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Our store was founded by '),
                TextSpan(
                  text: 'Atabik Zahid',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text:
                      ' with the vision of bringing traditional herbal '
                      'products into a modern, easy-to-use digital platform.',
                ),
              ],
            ),
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 10),
          const Text(
            'Through this store, Atabik aims to make herbal products more '
            'accessible while helping customers discover products that may '
            'suit their wellness needs. The platform combines an online '
            'herbal store with technology-driven features, including an '
            'AI-powered assistant designed to help users explore relevant '
            'products.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 10),
          const Text(
            'Our mission is simple to make natural wellness more accessible, '
            'convenient, and understandable through technology.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 16),
          const Divider(),
          Row(
            children: [
              const Icon(Icons.phone_outlined, color: AppColors.forest),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  '03009117094',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              IconButton(
                tooltip: 'Call 03009117094',
                onPressed: () => _openContact(
                  context,
                  Uri(scheme: 'tel', path: '03009117094'),
                ),
                icon: const Icon(Icons.call_outlined),
              ),
              IconButton(
                tooltip: 'WhatsApp 03009117094',
                onPressed: () =>
                    _openContact(context, Uri.https('wa.me', '/923009117094')),
                icon: const Icon(Icons.chat_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openContact(BuildContext context, Uri uri) async {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the contact app.')),
      );
    }
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Panel(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        child: Column(
          children: [
            Text(value, style: displayStyle(size: 22, color: AppColors.forest)),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.color = AppColors.forest,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radius),
      ),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color == AppColors.danger
              ? const Color(0xFFF4E1DF)
              : AppColors.sage,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: color == AppColors.danger ? color : AppColors.ink,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: onTap == null ? null : const Icon(Icons.chevron_right_rounded),
    );
  }
}
