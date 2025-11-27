import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/build_home_row_info.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/popular_body.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildHomeInfoRow(),
              const Gap(5),
              PopularBody(),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

