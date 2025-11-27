class LoginResponseModel {
  final int status;
  final String message;
  final LoginData data;

  LoginResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json['status'],
      message: json['message'],
      data: LoginData.fromJson(json['data']),
    );
  }
}

class LoginData {
  final UserData data;
  final String token;

  LoginData({
    required this.data,
    required this.token,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      data: UserData.fromJson(json['data']),
      token: json['token'],
    );
  }
}

class UserData {
  final String name;
  final String email;
  final String address;
  final String phone;

  UserData({
    required this.name,
    required this.email,
    required this.address,
    required this.phone,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'],
      email: json['email'],
      address: json['address'],
      phone: json['phone'],
    );
  }

  toJson(){
    return {
      "name":name,
      "email":email,
      "address":address,
      "phone":phone,
    };
  }
}
