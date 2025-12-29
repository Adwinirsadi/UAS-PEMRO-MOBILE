import 'package:flutter/material.dart';
import 'order_history_page.dart';
import 'wishlist_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: Column(
        children: [
          const SizedBox(height: 24),
          const CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 40),
          ),
          const SizedBox(height: 8),
          const Text(
            'Adwin Irsadi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text('adwin@example.com'),

          const SizedBox(height: 24),

          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Riwayat Pembelian'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const OrderHistoryPage(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text('Wishlist'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WishlistPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
