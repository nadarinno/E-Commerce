import 'package:e_commerce/model/product.dart';

abstract class FavoriteEvent {}

class ToggleFavorite extends FavoriteEvent {
  final Product product;
  ToggleFavorite(this.product);
}