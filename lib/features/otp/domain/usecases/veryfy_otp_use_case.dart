
import 'package:e_store/features/otp/domain/repositories/otp_repository.dart';

class VerifyOtpUseCase {
  VerifyOtpUseCase({ required OtpRepository repository}) : _repository = repository;

  final OtpRepository _repository;

  Future<void> call({
    required String email,
    required String code,
  }) {
    return _repository.verifyOtp(
      email: email,
      code: code,
    );
  }
}
