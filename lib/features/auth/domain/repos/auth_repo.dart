import 'package:dartz/dartz.dart';
import 'package:market_hub/core/errors/failures.dart';
import 'package:market_hub/features/auth/data/models/login_response_model.dart';
import 'package:market_hub/features/auth/data/models/register_response_model.dart';
import 'package:market_hub/features/auth/domain/entities/login_request_entities.dart';
import 'package:market_hub/features/auth/domain/entities/register_request_entities.dart';

abstract class AuthRepo {

  Future<Either<Failure,RegisterResponseModel>> register(RegisterRequestEntities registerRequestEntities);
  Future<Either<Failure,LoginResponseModel>> login(LoginRequestEntities loginRequestEntities);

}