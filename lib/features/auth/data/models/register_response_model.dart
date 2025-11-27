class RegisterResponseModel {
  final int status;
  final String message;
  final RegisterData? data;
  final Map<String, List<String>>? errors;

  RegisterResponseModel({
    required this.status,
    required this.message,
    this.data,
    this.errors,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<String>>? parsedErrors;
    if (json['errors'] != null) {
      parsedErrors = {};
      final errorsMap = Map<String, dynamic>.from(json['errors']);
      errorsMap.forEach((key, value) {
        parsedErrors![key] = (value as List).map((e) => e.toString()).toList();
      });
    }
    return RegisterResponseModel(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? RegisterData.fromJson(json['data'])
          : null,
      errors: parsedErrors,
    );
  }
}

class RegisterData {
  final String name;
  final String email;
  final String address;
  final String phone;

  RegisterData({
    required this.name,
    required this.email,
    required this.address,
    required this.phone,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) {
    return RegisterData(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}
