part of 'login_cubit.dart';


sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LoginLoadingState extends LoginState {}
final class LoginSuccessState extends LoginState {
  final LoginResponseModel loginResponseModel;
  LoginSuccessState({required this.loginResponseModel});
}
final class LoginErrorState extends LoginState {
  final String message;
  LoginErrorState({required this.message});
}
