import 'package:market_hub/features/settings/domain/entities/logout_entity.dart';

class LogoutRequestModel extends LogoutEntity{

  LogoutRequestModel({required super.token});

  Map<String, dynamic> toJson() {
    return {
      'token': token,
    };
  }
}