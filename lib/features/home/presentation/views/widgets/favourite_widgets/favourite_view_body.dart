import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/home/domain/entites/favorite_entity.dart';
import 'package:market_hub/features/home/presentation/cubits/favorite_cubit/favorite_cubit.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/popular_product_item.dart';

class FavouriteViewBody extends StatelessWidget {
  const FavouriteViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit, List<FavoriteEntity>>(
      builder: (context, favorites) {
        if (favorites.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 80,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  "There is no favorites yet ! ",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            return PopularProductItem(product: favorites[index]);
          },
        );
      },
    );
  }
}
