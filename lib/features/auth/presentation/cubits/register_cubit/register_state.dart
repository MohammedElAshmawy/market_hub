part of 'register_cubit.dart';

sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}
final class RegisterSuccessState extends RegisterState {
  final RegisterResponseModel registerResponseModel;
  RegisterSuccessState({required this.registerResponseModel});
}
final class RegisterLoadingState extends RegisterState {}
final class RegisterErrorState extends RegisterState {
  final String message;
  RegisterErrorState(this.message);
}
