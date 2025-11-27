import 'package:flutter/material.dart';
import 'package:market_hub/features/on_boarding/presentation/views/widgets/on_boarding_view_body.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  static const routName = "onBoardingRoute";

  @override
  Widget build(BuildContext context) {
    return OnBoardingViewBody();
  }
}
