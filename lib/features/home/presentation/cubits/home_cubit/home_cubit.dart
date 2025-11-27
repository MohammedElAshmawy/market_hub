import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/cart/presentation/views/cart_view.dart';
import 'package:market_hub/features/home/presentation/views/widgets/favourite_widgets/favourite_view_body.dart';
import 'package:market_hub/features/home/presentation/views/widgets/home_widgets/home_view_body.dart';
import 'package:market_hub/features/settings/presentation/views/setting_view.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;


  List<Widget> screens = [
    HomeViewBody(),
    FavouriteViewBody(),
    CartView(),
    SettingView(),
  ];
  void changeNavBar(int index) {
    currentIndex = index;
    emit(BottomNavState());
  }

}
