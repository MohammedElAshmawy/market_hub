import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/settings/data/models/logout_response_model.dart';
import 'package:market_hub/features/settings/domain/repo/setting_repo.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit(this.settingRepo) : super(LogoutInitial());

  final SettingRepo settingRepo;

  Future<void> logout({required String token}) async {
    emit(LogoutLoadingState());
    var result = await settingRepo.logout(token: token);

    result.fold(
      (failure) =>
          emit(LogoutErrorState(message: failure.errMessage)),
      (logoutResponse) =>
          emit(LogoutSuccessState(logoutResponseModel: logoutResponse)),
    );
  }
}
