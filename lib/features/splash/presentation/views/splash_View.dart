import 'package:flutter/material.dart';
import 'package:market_hub/features/splash/presentation/views/widgets/splashView_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  static const routName="splash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashViewBody(),
    );
  }
}
