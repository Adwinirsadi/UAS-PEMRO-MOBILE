import 'product.dart';

class Wishlist {
  static final List<Product> _items = [];

  static List<Product> get items => _items;

  static void add(Product product) {
    if (!_items.any((p) => p.id == product.id)) {
      _items.add(product);
    }
  }

  static void remove(Product product) {
    _items.removeWhere((p) => p.id == product.id);
  }

  static bool contains(Product product) {
    return _items.any((p) => p.id == product.id);
  }
}
