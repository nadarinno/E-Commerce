import 'cartbloc.dart';
class CartState {
  final List<CartItem> items;

  CartState(this.items);

  double get total =>
      items.fold(0, (sum, e) => sum + e.product.price * e.quantity);
  }