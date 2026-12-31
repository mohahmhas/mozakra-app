import 'package:e_store/core/device/device_metadata.dart';

class LoginRequestModel {
  const LoginRequestModel({
    required this.email,
    required this.password,
    required this.device,
  });

  final String email;
  final String password;
   final DeviceMetadata device;

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'device': device.toJson(),
    };
  }
  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      email: json['email'] as String,
      password: json['password'] as String,
      device: DeviceMetadata(
        deviceId: json['device']['deviceId'] as String,
        deviceName: json['device']['deviceName'] as String,
        deviceType: json['device']['deviceType'] as String,
        platform: json['device']['platform'] as String,
        osVersion: json['device']['osVersion'] as String,
        appVersion: json['device']['appVersion'] as String,
      ),
    );
  }
}
