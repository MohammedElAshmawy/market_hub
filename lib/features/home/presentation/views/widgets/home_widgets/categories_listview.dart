import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/category_item.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});   // ← أهو الحل

  final List<Map<String, dynamic>> categories = const [
    {"title": "Electronics", "icon": Iconsax.electricity},
    {"title": "Fashion", "icon": Icons.checkroom},
    {"title": "Home", "icon": Icons.chair_alt},
    {"title": "Beauty", "icon": Icons.spa},
    {"title": "Sports", "icon": Icons.sports_soccer},
    {"title": "Toys", "icon": Icons.extension},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 20),
        itemBuilder: (context, index) {
          return CategoryItem(
            title: categories[index]["title"],
            icon: categories[index]["icon"],
          );
        },
      ),
    );
  }
}
