import 'package:flutter/material.dart';
import '../models/order_history.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = OrderHistory.orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pembelian')),
      body: orders.isEmpty
          ? const Center(child: Text('Belum ada pembelian'))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text('Pesanan ${index + 1}'),
                    subtitle:
                        Text('${order.length} produk dibeli'),
                  ),
                );
              },
            ),
    );
  }
}
