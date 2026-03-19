import 'package:flutter_bloc/flutter_bloc.dart';
import 'searchevent.dart';
import 'searchstate.dart';
import 'package:e_commerce/model/product.dart';
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final List<Product> allProducts;

  SearchBloc(this.allProducts) : super(SearchState(allProducts)) {
    on<SearchProducts>((event, emit) {
      final query = event.query.toLowerCase();
      final filtered = allProducts.where((product) {
        return product.name.toLowerCase().contains(query);
      }).toList();
      emit(SearchState(filtered));
    });
  }
}