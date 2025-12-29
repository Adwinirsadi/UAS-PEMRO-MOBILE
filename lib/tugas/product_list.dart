import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/product.dart';
import 'product_detail.dart';
import '../services/supabase_service.dart';

// fallback demo (kalau Supabase kosong)
final List<Product> demoProducts = [
  Product(
    id: 'p1',
    name: 'Cupang Giant',
    category: 'Cupang',
    description: 'Warna cerah, cocok akuarium kecil.',
    price: 35000,
    image: 'cupang_giant.jpg',
  ),
  Product(
    id: 'p2',
    name: 'Channa Auranti',
    category: 'Channa',
    description: 'Ikan predator kecil, tahan banting.',
    price: 120000,
    image: 'channa_auranti.jpeg',
  ),
  Product(
    id: 'p3',
    name: 'Neon Tetra',
    category: 'Tetra',
    description: 'Ikan sekolah kecil, sangat indah.',
    price: 5000,
    image: 'neon_tetra.jpg',
  ),
  Product(
    id: 'p4',
    name: 'Pakan Premium 1kg',
    category: 'Pakan',
    description: 'Pakan berkualitas, nutrisi seimbang.',
    price: 12000,
    image: 'pakan_premium.jpg',
  ),
];

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late Future<List<Product>> _productsFuture;

  final rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 3,
  );

  @override
  void initState() {
    super.initState();
    _productsFuture = _fetchProducts();
  }

  Future<List<Product>> _fetchProducts() async {
    try {
      final data = await SupabaseService.getProducts();

      if (data.isEmpty) return demoProducts;

      return data.map((item) {
        return Product(
          id: item['id'] ?? '',
          name: item['name'] ?? '',
          category: item['category'] ?? '',
          description: item['description'] ?? '',
          price: (item['price'] as num).toDouble(),
          image: item['image'] ?? '',
        );
      }).toList();
    } catch (e) {
      debugPrint('❌ Error fetch products: $e');
      return demoProducts;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data ?? [];

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, i) {
              final p = products[i];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailPage(product: p),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // ================= IMAGE =================
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image.network(
                            SupabaseService.getProductImageUrl(p.image),
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 48),
                            ),
                          ),
                        ),
                      ),

                      // ================= INFO =================
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.category,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  rupiah.format(p.price),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                                const Icon(
                                  Icons.shopping_cart_outlined,
                                  size: 18,
                                  color: Colors.teal,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
