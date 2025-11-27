import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:market_hub/core/utils/text_Styles.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/categories_listview.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/popular_product_item_listview.dart';
import 'package:market_hub/gen/assets.gen.dart';

class PopularBody extends StatelessWidget {
  const PopularBody({super.key});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(12),
          Text(
            "Categories",
            textAlign: TextAlign.start,
            style: TextStyles.bold19,
          ),
          Gap(12),
          CategoriesListView(),
          Gap(16),
          Text(
            "Popular products",
            textAlign: TextAlign.start,
            style: TextStyles.bold19,
          ),
          Gap(16),
          ProductsListView(),
        ],
      ),
    );
  }
}