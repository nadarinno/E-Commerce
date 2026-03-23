import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/bloc/favorite/favoritebloc.dart';
import 'package:e_commerce/bloc/favorite/favoritestate.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state.favorites.isEmpty) {
            return Center(child: Text("No favorites yet."));
          }
          return ListView.builder(
            itemCount: state.favorites.length,
            itemBuilder: (context, index) {
              final product = state.favorites[index];
              return ListTile(
                leading: Image.network(product.image, width: 50, fit: BoxFit.cover),
                title: Text(product.name),
                subtitle: Text("\$${product.price}"),
              );
            },
          );
        },
      ),
    );
  }
}