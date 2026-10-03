import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/store_order.dart';
import '../../state/nav_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/session_controller.dart';
import '../../utils/format.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'auth_screen.dart';
import 'order_detail_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final ordersController = context.watch<OrdersController>();

    Widget body;
    if (!session.isSignedIn) {
      body = EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'Track your orders',
        message: 'Sign in to see your order history and delivery status.',
        actionLabel: 'Sign in',
        onAction: () => AuthScreen.open(context),
      );
    } else if (ordersController.isLoading && ordersController.orders.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (ordersController.error != null && ordersController.orders.isEmpty) {
      body = ErrorRetry(
        message: ordersController.error!,
        onRetry: ordersController.load,
      );
    } else if (ordersController.orders.isEmpty) {
      body = EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No orders yet',
        message: 'When you place an order it will appear here.',
        actionLabel: 'Start shopping',
        onAction: () => context.read<NavController>().openShop(),
      );
    } else {
      final orders = ordersController.orders;
      body = RefreshIndicator(
        color: AppColors.forest,
        onRefresh: ordersController.load,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 24),
          itemCount: orders.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) => OrderCard(order: orders[index]),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My orders'),
        actions: [
          if (session.isSignedIn)
            IconButton(
              tooltip: 'Refresh',
              onPressed: ordersController.isLoading ? null : ordersController.load,
              icon: const Icon(Icons.refresh_rounded),
            ),
        ],
      ),
      body: body,
    );
  }
}

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order});

  final StoreOrder order;

  @override
  Widget build(BuildContext context) {
    final preview = order.items.map((item) => item.productName).take(3).join(', ');
    final more = order.items.length > 3 ? ' +${order.items.length - 3} more' : '';
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => OrderDetailScreen(orderId: order.id),
          ),
        ),
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.orderNumber,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                  ),
                  OrderStatusChip(status: order.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                formatDateTime(order.createdAt),
                style: const TextStyle(color: AppColors.muted, fontSize: 12.5),
              ),
              const SizedBox(height: 10),
              Text(
                '$preview$more',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(height: 1.35),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    '${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}',
                    style: const TextStyle(color: AppColors.muted),
                  ),
                  const Spacer(),
                  Text(
                    formatRupees(order.total),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.forest,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
