import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:market_hub/features/home/domain/entites/favorite_entity.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<List<FavoriteEntity>> {
  final Box<FavoriteEntity> favoritesBox;

  FavoriteCubit(this.favoritesBox) : super(favoritesBox.values.toList());

  void toggleFavorite(FavoriteEntity product) {
    if (state.contains(product)) {
      final newList = state.where((p) => p.name != product.name).toList();
      favoritesBox.clear();
      favoritesBox.addAll(newList);
      emit(newList);
    } else {
      favoritesBox.add(product);
      emit([...state, product]);
    }
  }

  bool isFavorite(FavoriteEntity product) {
    return state.any((p) => p.name == product.name);
  }
}
