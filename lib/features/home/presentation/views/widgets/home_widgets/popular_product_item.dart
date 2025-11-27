import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/home/domain/entites/favorite_entity.dart';
import 'package:market_hub/features/home/presentation/cubits/favorite_cubit/favorite_cubit.dart';
import 'package:market_hub/gen/assets.gen.dart';

class PopularProductItem extends StatelessWidget {
  final FavoriteEntity product;

  const PopularProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final favoritesCubit = context.watch<FavoriteCubit>();
    bool isSelected = favoritesCubit.isFavorite(product);
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Assets.images.hotSale.image(
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${product.price}\$",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 1,
          child: IconButton(
            color: Colors.black,
            onPressed: () {
              context.read<FavoriteCubit>().toggleFavorite(product);
            },
            icon: Icon(
              isSelected ? Icons.favorite : Icons.favorite_outline_outlined,
            ),
          ),
        ),
      ],
    );
  }
}


