import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/store_order.dart';
import '../../services/store_api.dart';
import '../../state/catalog_controller.dart';
import '../../state/orders_controller.dart';
import '../../utils/format.dart';
import '../theme.dart';
import '../widgets/common.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  bool _cancelling = false;

  Future<void> _cancel(StoreOrder order) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel this order?'),
        content: Text('Order ${order.orderNumber} will be cancelled.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep order'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cancel order'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final orders = context.read<OrdersController>();
    final catalog = context.read<CatalogController>();
    setState(() => _cancelling = true);
    try {
      await orders.cancel(order.id);
      catalog.load(); // stock was returned
      if (mounted) showMessage(context, 'Your order was cancelled.');
    } on StoreException catch (error) {
      if (mounted) showMessage(context, error.message, isError: true);
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrdersController>();
    final order = orders.orderById(widget.orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order')),
        body: orders.isLoading
            ? const Center(child: CircularProgressIndicator())
            : EmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'Order not found',
                message: 'Pull to refresh your orders and try again.',
                actionLabel: 'Refresh',
                onAction: orders.load,
              ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(order.orderNumber)),
      body: RefreshIndicator(
        color: AppColors.forest,
        onRefresh: orders.load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 8, AppSpacing.page, 32),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Placed ${formatDateTime(order.createdAt)}',
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ),
                OrderStatusChip(status: order.status),
              ],
            ),
            const SizedBox(height: 16),
            Panel(child: _ProgressTracker(status: order.status)),
            const SizedBox(height: 16),
            Text('Items', style: displayStyle(size: 18)),
            const SizedBox(height: 10),
            Panel(
              child: Column(
                children: [
                  for (final item in order.items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.productName,
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '${item.packSize.isEmpty ? '' : '${item.packSize} · '}'
                                  '${item.quantity} × ${formatRupees(item.unitPrice)}',
                                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          Text(formatRupees(item.lineTotal)),
                        ],
                      ),
                    ),
                  const Divider(height: 20),
                  SummaryRow(label: 'Subtotal', value: formatRupees(order.subtotal)),
                  SummaryRow(
                    label: 'Delivery',
                    value: order.deliveryFee == 0 ? 'Free' : formatRupees(order.deliveryFee),
                  ),
                  const Divider(height: 20),
                  SummaryRow(label: 'Total', value: formatRupees(order.total), emphasize: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Delivery', style: displayStyle(size: 18)),
            const SizedBox(height: 10),
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.customerName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(order.phone),
                  const SizedBox(height: 4),
                  Text(
                    [order.address, if (order.city.isNotEmpty) order.city].join(', '),
                    style: const TextStyle(height: 1.4),
                  ),
                  if (order.notes.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Note: ${order.notes}',
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ],
                  const Divider(height: 24),
                  const Row(
                    children: [
                      Icon(Icons.payments_outlined, size: 18, color: AppColors.forest),
                      SizedBox(width: 8),
                      Text('Cash on delivery'),
                    ],
                  ),
                ],
              ),
            ),
            if (order.status.canCustomerCancel) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: _cancelling ? null : () => _cancel(order),
                icon: _cancelling
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.close_rounded),
                label: const Text('Cancel order'),
              ),
              const SizedBox(height: 6),
              const Text(
                'You can cancel until the store confirms your order.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProgressTracker extends StatelessWidget {
  const _ProgressTracker({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.cancelled) {
      return const Row(
        children: [
          Icon(Icons.cancel_outlined, color: AppColors.danger),
          SizedBox(width: 10),
          Expanded(child: Text('This order was cancelled.')),
        ],
      );
    }
    const steps = OrderStatus.progressSteps;
    final current = steps.indexOf(status);
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: i <= current ? AppColors.forest : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: i <= current ? AppColors.forest : AppColors.line,
                        width: 2,
                      ),
                    ),
                    child: i <= current
                        ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
                        : null,
                  ),
                  if (i < steps.length - 1)
                    Container(
                      width: 2,
                      height: 22,
                      color: i < current ? AppColors.forest : AppColors.line,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  steps[i].label,
                  style: TextStyle(
                    fontWeight: i == current ? FontWeight.w700 : FontWeight.w500,
                    color: i <= current ? AppColors.ink : AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
