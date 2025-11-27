class LogoutResponseModel {
  final int status;
  final String message;
  final bool data;

  LogoutResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LogoutResponseModel.fromJson(Map<String, dynamic> json) {
    return LogoutResponseModel(
      status: json['status'] as int,
      message: json['message'] as String,
      data: json['data'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }
}
