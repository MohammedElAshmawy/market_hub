import 'package:get_it/get_it.dart';
import 'package:market_hub/core/services/api_service.dart';
import 'package:market_hub/features/auth/data/repos/auth_repo_impl/auth_repo_impl.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';
import 'package:market_hub/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:market_hub/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:market_hub/features/settings/data/repo/setting_repo_impl.dart';
import 'package:market_hub/features/settings/domain/repo/setting_repo.dart';
import 'package:market_hub/features/settings/presentation/cubit/logout_cubit.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  /// Services
  getIt.registerLazySingleton<ApiService>(() => ApiService());
  /// Repositories
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SettingRepo>(
        () => SettingRepoImpl(apiService: getIt<ApiService>()),
  );
  /// Cubits
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt<AuthRepo>()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<AuthRepo>()));
  getIt.registerFactory<LogoutCubit>(() => LogoutCubit(getIt<SettingRepo>()));
}
