import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/model/product.dart';
import 'cartevent.dart';
import 'cartstate.dart';
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) {

    on<AddToCart>((event, emit) {
      final items = List<CartItem>.from(state.items);

      final index =
      items.indexWhere((e) => e.product == event.product);

      if (index != -1) {
        items[index].quantity++;
      } else {
        items.add(CartItem(product: event.product));
      }

      emit(CartState(items));
    });

    on<RemoveFromCart>((event, emit) {
      final items = List<CartItem>.from(state.items);
      items.removeWhere((e) => e.product == event.product);
      emit(CartState(items));
    });
  }
}