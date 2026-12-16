
import 'package:equatable/equatable.dart';

class RegisterResultEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final bool verificationRequired;
  final bool emailSent;

  const RegisterResultEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.verificationRequired,
    required this.emailSent,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    verificationRequired,
    emailSent,
  ];
}
