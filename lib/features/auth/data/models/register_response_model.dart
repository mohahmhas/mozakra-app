
import 'package:e_store/features/auth/data/models/user_model.dart';

class RegisterResponseModel {
  final UserModel user;
  final bool verificationRequired;
  final bool emailSent;

  const RegisterResponseModel({
    required this.user,
    required this.verificationRequired,
    required this.emailSent,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    
    return RegisterResponseModel(
      user: UserModel.fromJson(
        json['user'] as Map<String, dynamic>,
      ),
      verificationRequired:
          json['verificationRequired'] as bool? ?? false,
      emailSent: json['emailSent'] as bool? ?? false,
    );
  }
}
