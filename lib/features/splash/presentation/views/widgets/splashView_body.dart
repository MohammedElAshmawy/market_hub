import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';
import 'package:market_hub/features/home/presentation/views/home_view.dart';
import 'package:market_hub/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:market_hub/gen/assets.gen.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      executeNavigation();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child:
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Assets.images.appIcon.image(
                width: 120,
                height: 120
              ),
            ),
          )
        ],
      ),
    );
  }

  void executeNavigation() async {
    var name = myBox!.get("name");
    print(name);
    if (name == null) {
      await Future.delayed(const Duration(seconds: 3));
      Navigator.pushReplacementNamed(context, OnBoardingView.routName);
    }
    else {
      Navigator.pushReplacementNamed(context, HomeView.routeName);
    }
  }
}
