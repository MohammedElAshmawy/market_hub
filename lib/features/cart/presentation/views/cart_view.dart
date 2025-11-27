import 'package:flutter/material.dart';
import 'package:market_hub/features/cart/presentation/views/widgets/cart_view_body.dart';


class CartView extends StatelessWidget {
  const CartView({super.key});

  static const routeName="cartView";

  @override
  Widget build(BuildContext context) {
    return CartViewBody();
  }
}