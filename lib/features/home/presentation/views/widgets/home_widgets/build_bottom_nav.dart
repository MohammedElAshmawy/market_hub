import 'package:flutter/material.dart';
import 'package:market_hub/core/utils/colors.dart';
import 'package:market_hub/features/home/presentation/cubits/home_cubit/home_cubit.dart';

Container buildBottomNav(HomeCubit cubit) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(25),
        topRight: Radius.circular(25),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.darkGreyColor,
          blurRadius: 10,
          offset: const Offset(0, -3),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(25),
        topRight: Radius.circular(25),
      ),
      child: BottomNavigationBar(
        backgroundColor: AppColors.whiteColor,
        currentIndex: cubit.currentIndex,
        onTap: cubit.changeNavBar,
        selectedItemColor: AppColors.black,
        unselectedItemColor: Colors.grey[500],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined,),
              activeIcon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline_rounded),
              activeIcon: Icon(Icons.favorite_outlined),
              label: 'Favourite'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              activeIcon: Icon(Icons.shopping_cart),
              label: 'My cart'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    ),
  );
}
