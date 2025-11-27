import 'package:flutter/material.dart';
import 'package:market_hub/features/home/domain/entites/favorite_entity.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/popular_product_item.dart';
import 'package:market_hub/gen/assets.gen.dart';

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 370,
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 16),
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: 10,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return PopularProductItem(
            product: FavoriteEntity(
              imageUrl: Assets.images.hotSale.path,
              name: "Product ${index + 1}",
              description:
              "This is a cool product with high quality and amazing features.",
              price: "19.99"),
          );
        },
      ),
    );
  }

}