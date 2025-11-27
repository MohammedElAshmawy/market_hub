import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:market_hub/core/errors/exceptions.dart';
import 'package:market_hub/core/errors/failures.dart';
import 'package:market_hub/core/services/api_service.dart';
import 'package:market_hub/core/utils/constants.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';
import 'package:market_hub/features/settings/data/models/logout_request_model.dart';
import 'package:market_hub/features/settings/data/models/logout_response_model.dart';
import 'package:market_hub/features/settings/domain/repo/setting_repo.dart';

class SettingRepoImpl extends SettingRepo {
  final ApiService apiService;

  SettingRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, LogoutResponseModel>> logout({
    required String token,
  }) async {
    try {
      var response = await apiService.post(
        url: baseUrl + logoutEndPoint,
        token: myBox!.get("token"),
        body:
        LogoutRequestModel(token: token).toJson(),
      );
      final logoutResponse = LogoutResponseModel.fromJson(response);
      return Right(logoutResponse);
    } on DioException catch (dioError) {
      print(dioError.toString());
      return Left(ServerFailure.fromDioExceptionError(dioError));
    } on CustomException catch (e) {
      print(e.toString());
      return Left(ServerFailure(e.message));
    } catch (e) {
      print(e.toString());
      return Left(ServerFailure("unexpected error occurred $e"));
    }
  }
}
