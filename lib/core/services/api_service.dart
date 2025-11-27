import 'package:dio/dio.dart';
import 'package:market_hub/core/errors/exceptions.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<dynamic> post({required String url, required dynamic body, String? token}) async {
    try {
      final headers = {
        'Content-Type': 'application/json',
        if (token != null)
          'Authorization': 'Bearer $token',
      };

      final response = await _dio.post(
        url,
        data: body,
        options: Options(headers: headers,
            validateStatus: (status) => true),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        final message = _extractMessage(response.data);
        throw CustomException(message: message);
      }
    } on DioException catch (e) {
      throw CustomException(message: e.message ?? 'Network error occurred');
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  String _extractMessage(dynamic data) {
    if (data is Map) {
      if (data['errors'] != null && data['errors'] is Map) {
        final firstKey = data['errors'].keys.first;
        final firstErrorList = data['errors'][firstKey];
        if (firstErrorList is List && firstErrorList.isNotEmpty) {
          return firstErrorList.first;
        }
      }
      if (data['message'] != null) {
        return data['message'];
      }
    }
    return 'Unknown server error';
  }
}
