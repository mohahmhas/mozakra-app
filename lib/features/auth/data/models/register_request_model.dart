class RegisterRequestModel {
  const RegisterRequestModel({
    required this.name,
    required this.email,
    required this.password,
    required this.device,
    
  });

  final String name;
  final String email;
  final String password;
  final DeviceMetadata device;


  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'device': device.toJson(),
    };
  }

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) {
    return RegisterRequestModel(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      device: DeviceMetadata.fromJson(json['device'] as Map<String, dynamic>),
    );
  }
}
