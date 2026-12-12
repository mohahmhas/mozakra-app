
import 'package:e_store/features/otp/data/datasources/otp_remote_data_source_impl.dart';
import 'package:e_store/features/otp/domain/repositories/otp_repository.dart';

class OtpRepositoryImpl implements OtpRepository {
  OtpRepositoryImpl({
    required OtpRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final OtpRemoteDataSource _remoteDataSource;

  @override
  Future<void> verifyOtp({
    required String email,
    required String code,
  }) {
    return _remoteDataSource.verifyOtp(
      email: email,
      code: code,
    );
  }

  @override
  Future<void> resendOtp({
    required String email,
  }) {
    return _remoteDataSource.resendOtp(
      email: email,
    );
  }
}
