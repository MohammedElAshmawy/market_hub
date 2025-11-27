class RegisterRequestEntities {

  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;
  final String address;
  final String phone;

  RegisterRequestEntities({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.address,
    required this.phone});
}