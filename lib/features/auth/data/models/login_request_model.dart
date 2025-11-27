import 'package:market_hub/features/auth/domain/entities/login_request_entities.dart';

class LoginRequestModel extends LoginRequestEntities{
  LoginRequestModel({required super.email, required super.password});



  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}