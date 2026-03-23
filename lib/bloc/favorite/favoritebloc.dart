import 'package:flutter_bloc/flutter_bloc.dart';
import 'favoriteevent.dart';
import 'favoritestate.dart';
import 'package:e_commerce/model/product.dart';


class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(FavoriteState([])) {
    on<ToggleFavorite>((event, emit) {
      final current = List<Product>.from(state.favorites);
      if (current.contains(event.product)) {
        current.remove(event.product);
      } else {
        current.add(event.product);
      }
      emit(FavoriteState(current));
    });
  }
}