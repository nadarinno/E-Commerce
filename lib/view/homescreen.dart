import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/bloc/search/searchbloc.dart';
import 'package:e_commerce/bloc/search/searchevent.dart';
import 'package:e_commerce/bloc/search/searchstate.dart';
import 'package:e_commerce/bloc/cart/cartbloc.dart';
import 'package:e_commerce/bloc/cart/cartevent.dart';
import 'package:e_commerce/bloc/favorite/favoritebloc.dart';
import 'package:e_commerce/bloc/favorite/favoriteevent.dart';
import 'package:e_commerce/bloc/favorite/favoritestate.dart';
import 'cartscreen.dart';
import 'favoritescreen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Store"),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => FavoriteScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CartScreen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                context.read<SearchBloc>().add(SearchProducts(value));
              },
              decoration: InputDecoration(
                hintText: "Search products...",
                filled: true,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          // Product Grid
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state.results.isEmpty) {
                  return Center(child: Text("No products found."));
                }
                return GridView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: state.results.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, index) {
                    final product = state.results[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(20)),
                            child: Image.network(
                              product.image,
                              height: 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text(product.name,
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text("\$${product.price}"),
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              BlocBuilder<FavoriteBloc, FavoriteState>(
                                builder: (context, favState) {
                                  final isFav = favState.favorites.contains(product);
                                  return IconButton(
                                    icon: Icon(
                                        isFav ? Icons.favorite : Icons.favorite_border,
                                        color: isFav ? Colors.red : null),
                                    onPressed: () {
                                      context
                                          .read<FavoriteBloc>()
                                          .add(ToggleFavorite(product));

                                       ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content:
                                            Text("${product.name} added to favorate!")),
                                      );
                                    },
                                  );
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.add_shopping_cart),
                                onPressed: () {
                                  context.read<CartBloc>().add(AddToCart(product));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content:
                                        Text("${product.name} added to cart!")),
                                  );
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}