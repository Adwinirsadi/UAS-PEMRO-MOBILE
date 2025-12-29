import 'product.dart';

class Cart {
  static final List<Product> _items = [];

  static List<Product> get items => _items;

  static void add(Product product) {
    _items.add(product);
  }

  static void remove(int index) {
    _items.removeAt(index);
  }

  static void clear() {
    _items.clear();
  }

  static double get totalPrice {
    double total = 0;
    for (var p in _items) {
      total += p.price;
    }
    return total;
  }
}
