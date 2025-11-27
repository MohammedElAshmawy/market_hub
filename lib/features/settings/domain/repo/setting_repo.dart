import 'package:dartz/dartz.dart';
import 'package:market_hub/core/errors/failures.dart';
import 'package:market_hub/features/settings/data/models/logout_response_model.dart';

abstract class SettingRepo{

  Future<Either<Failure,LogoutResponseModel>> logout({required String token});

}