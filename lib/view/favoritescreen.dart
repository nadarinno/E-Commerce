import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/bloc/favorite/favoritebloc.dart';
import 'package:e_commerce/bloc/favorite/favoritestate.dart';
import 'package:e_commerce/bloc/favorite/favoriteevent.dart';

// class FavoriteScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Favorites")),
//       body: BlocBuilder<FavoriteBloc, FavoriteState>(
//         builder: (context, state) {
//           if (state.favorites.isEmpty) {
//             return Center(child: Text("No favorites yet!"));
//           }
//
//           return GridView.builder(
//             padding: EdgeInsets.all(10),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               mainAxisSpacing: 10,
//               crossAxisSpacing: 10,
//               childAspectRatio: 0.7,
//             ),
//             itemCount: state.favorites.length,
//             itemBuilder: (context, index) {
//               final product = state.favorites[index];
//               return Card(
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15)),
//                 child: Column(
//                   children: [
//                     Image.network(
//                       product.image,
//                       height: 100,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(8),
//                       child: Text(
//                         product.name,
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Text("\$${product.price}"),
//                     IconButton(
//                       icon: Icon(Icons.delete),
//                       onPressed: () {
//                         context
//                             .read<FavoriteBloc>()
//                             .add(ToggleFavorite(product));
//                       },
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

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