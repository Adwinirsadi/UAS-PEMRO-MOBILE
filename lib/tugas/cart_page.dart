import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';
import '../models/order_history.dart';
import 'success_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 3,
  );

  @override
  Widget build(BuildContext context) {
    final cartItems = Cart.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
      ),

      body: cartItems.isEmpty
          ? _emptyCart()
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 120),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return _cartItem(cartItems[index], index);
              },
            ),

      bottomNavigationBar:
          cartItems.isEmpty ? null : _checkoutBar(),
    );
  }

  // ======================
  // ITEM KERANJANG
  // ======================
  Widget _cartItem(product, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.image),
        title: Text(product.name),
        subtitle: Text(
          rupiah.format(product.price),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            setState(() {
              Cart.remove(index);
            });
          },
        ),
      ),
    );
  }

  // ======================
  // CHECKOUT BAR
  // ======================
  Widget _checkoutBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 6),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  rupiah.format(Cart.totalPrice),
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                _showCheckoutDialog();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }

  // ======================
  // DIALOG CHECKOUT
  // ======================
  void _showCheckoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Checkout'),
        content: const Text(
            'Apakah kamu yakin ingin melanjutkan checkout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              // ✅ SIMPAN KE RIWAYAT PEMBELIAN
              OrderHistory.addOrder(List.from(Cart.items));

              // ✅ KOSONGKAN CART
              Cart.clear();

              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SuccessPage(),
                ),
              );
            },
            child: const Text('Ya, Checkout'),
          ),
        ],
      ),
    );
  }

  // ======================
  // EMPTY CART
  // ======================
  Widget _emptyCart() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 80, color: Colors.grey),
          SizedBox(height: 12),
          Text('Keranjang masih kosong',
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
