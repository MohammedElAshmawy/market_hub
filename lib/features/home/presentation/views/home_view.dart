import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/home/presentation/cubits/home_cubit/home_cubit.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/build_bottom_nav.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const routeName = "homeView";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = HomeCubit.get(context);
          return Scaffold(
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: buildBottomNav(cubit),
          );
        },
      ),
    );
  }

}
