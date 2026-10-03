import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/store_order.dart';
import '../../state/nav_controller.dart';
import '../../utils/format.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'order_detail_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key, required this.order});

  final StoreOrder order;

  void _backToShell(BuildContext context, AppTab tab) {
    context.read<NavController>().goTo(tab);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _backToShell(context, AppTab.home);
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        color: AppColors.sage,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 52,
                        color: AppColors.forest,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Thank you for your order!',
                      textAlign: TextAlign.center,
                      style: displayStyle(size: 26),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'We’ve received your order and will call you to confirm '
                      'it shortly. You’ll pay in cash on delivery.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.muted, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                    Panel(
                      child: Column(
                        children: [
                          SummaryRow(label: 'Order number', value: order.orderNumber),
                          SummaryRow(
                            label: 'Items',
                            value: '${order.itemCount}',
                          ),
                          SummaryRow(
                            label: 'Deliver to',
                            value: order.city.isEmpty ? order.customerName : order.city,
                          ),
                          const Divider(height: 20),
                          SummaryRow(
                            label: 'Total (cash on delivery)',
                            value: formatRupees(order.total),
                            emphasize: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      onPressed: () {
                        final navigator = Navigator.of(context);
                        _backToShell(context, AppTab.orders);
                        navigator.push(
                          MaterialPageRoute<void>(
                            builder: (_) => OrderDetailScreen(orderId: order.id),
                          ),
                        );
                      },
                      child: const Text('Track my order'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      onPressed: () => _backToShell(context, AppTab.shop),
                      child: const Text('Continue shopping'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
