
import 'package:e_store/features/otp/domain/repositories/otp_repository.dart';

class ResendOtpUseCase {
  ResendOtpUseCase({ required OtpRepository repository}) : _repository = repository;

  final OtpRepository _repository;

  Future<void> call({
    required String email,
  }) {
    return _repository.resendOtp(email: email);
  }
}
