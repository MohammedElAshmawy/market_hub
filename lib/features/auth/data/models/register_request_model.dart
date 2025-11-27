import 'package:market_hub/features/auth/domain/entities/register_request_entities.dart';

class RegisterRequestModel extends RegisterRequestEntities{
  RegisterRequestModel({
    required super.name,
    required super.email,
    required super.password,
    required super.passwordConfirmation,
    required super.address,
    required super.phone
  });


  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) {
    return RegisterRequestModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      passwordConfirmation: json['password_confirmation'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'address': address,
      'phone': phone,
    };
  }
}
