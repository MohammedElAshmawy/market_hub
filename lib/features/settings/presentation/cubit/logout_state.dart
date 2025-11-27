part of 'logout_cubit.dart';

sealed class LogoutState {}

final class LogoutInitial extends LogoutState {}
final class LogoutLoadingState extends LogoutState {}
final class LogoutErrorState extends LogoutState {
  final String message;
  LogoutErrorState({required this.message});
}
final class LogoutSuccessState extends LogoutState {
  final LogoutResponseModel logoutResponseModel;
  LogoutSuccessState({required this.logoutResponseModel});
}
