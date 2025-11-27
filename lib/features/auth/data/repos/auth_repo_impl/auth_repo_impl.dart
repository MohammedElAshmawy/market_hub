import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:market_hub/core/errors/exceptions.dart';
import 'package:market_hub/core/errors/failures.dart';
import 'package:market_hub/core/services/api_service.dart';
import 'package:market_hub/core/utils/constants.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';
import 'package:market_hub/features/auth/data/models/login_request_model.dart';
import 'package:market_hub/features/auth/data/models/login_response_model.dart';
import 'package:market_hub/features/auth/data/models/register_request_model.dart';
import 'package:market_hub/features/auth/data/models/register_response_model.dart';
import 'package:market_hub/features/auth/domain/entities/login_request_entities.dart';
import 'package:market_hub/features/auth/domain/entities/register_request_entities.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  final ApiService apiService;

  AuthRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, RegisterResponseModel>> register(
    RegisterRequestEntities registerRequestEntities,
  ) async {
    try {
      var response = await apiService.post(
        url: baseUrl + registerEndPoint,
        body: RegisterRequestModel(
          name: registerRequestEntities.name,
          email: registerRequestEntities.email,
          password: registerRequestEntities.password,
          passwordConfirmation: registerRequestEntities.passwordConfirmation,
          address: registerRequestEntities.address,
          phone: registerRequestEntities.phone,
        ).toJson(),
      );

      final registerResponse = RegisterResponseModel.fromJson(response);
      cashRegisterData(registerResponse);
      return Right(registerResponse);
    } on DioException catch (dioError) {
      return Left(ServerFailure.fromDioExceptionError(dioError));
    } on CustomException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("unexpected error occurred $e"));
    }
  }

  @override
  Future<Either<Failure, LoginResponseModel>> login(
    LoginRequestEntities loginRequestEntities,
  ) async {
    try {
      var response = await apiService.post(
        url: baseUrl + loginEndPoint,
        body: LoginRequestModel(
          email: loginRequestEntities.email,
          password: loginRequestEntities.password,
        ).toJson(),
      );
      final loginResponse = LoginResponseModel.fromJson(response);
      cashLoginData(loginResponse);
      return Right(loginResponse);
    } on DioException catch (dioError) {
      return Left(ServerFailure.fromDioExceptionError(dioError));
    } on CustomException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("unexpected error occurred $e"));
    }
  }

}
