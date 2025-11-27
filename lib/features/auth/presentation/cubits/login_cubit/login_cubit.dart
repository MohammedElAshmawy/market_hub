import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/auth/data/models/login_request_model.dart';
import 'package:market_hub/features/auth/data/models/login_response_model.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepo) : super(LoginInitial());

  final AuthRepo authRepo;

  Future<void> login(LoginRequestModel login) async {
    emit(LoginLoadingState());
    var result=await authRepo.login(
        LoginRequestModel(
            email: login.email,
            password: login.password));
    result.fold(
        (failure)=>
        emit(LoginErrorState(message: failure.errMessage)),
        (loginResponse)=>
        emit(LoginSuccessState(loginResponseModel: loginResponse))

    );
  }
}