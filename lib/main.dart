import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:market_hub/core/helper/bloc_observer.dart';
import 'package:market_hub/core/helper/go_route_function.dart';
import 'package:market_hub/core/services/service_locator.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';
import 'package:market_hub/features/home/domain/entites/favorite_entity.dart';
import 'package:market_hub/features/home/presentation/cubits/favorite_cubit/favorite_cubit.dart';
import 'package:market_hub/features/splash/presentation/views/splash_View.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  myBox = await openHiveBox("myHiveBox");
  Bloc.observer = MyBlocObserver();
  final dir = await getApplicationDocumentsDirectory();
  Hive.init(dir.path);
  Hive.registerAdapter(FavoriteEntityAdapter());
  await Hive.openBox<FavoriteEntity>('favoritesBox');
  setupGetIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return BlocProvider(
      create: (context) => FavoriteCubit(Hive.box<FavoriteEntity>('favoritesBox')),
      child: MaterialApp(
        theme: ThemeData(
            fontFamily: "LilitaOne"
        ),
        debugShowCheckedModeBanner: false,
        onGenerateRoute: onGenerateRoute,
        initialRoute: SplashView.routName,
      ),
    );
  }
}