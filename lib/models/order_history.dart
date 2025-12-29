import 'product.dart';

class OrderHistory {
  static final List<List<Product>> _orders = [];

  static List<List<Product>> get orders => _orders;

  static void addOrder(List<Product> products) {
    _orders.add(List.from(products));
  }
}
