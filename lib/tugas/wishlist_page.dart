import 'package:flutter/material.dart';
import '../models/wishlist.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = Wishlist.items;

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: items.isEmpty
          ? const Center(child: Text('Wishlist kosong'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final p = items[index];
                return ListTile(
                  title: Text(p.name),
                  subtitle:
                      Text('Rp ${p.price.toStringAsFixed(0)}'),
                );
              },
            ),
    );
  }
}
