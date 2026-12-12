
import 'package:e_store/core/network/api_client.dart';
import 'package:e_store/core/network/interceptors/auth_interceptor.dart';
import 'package:e_store/features/otp/data/datasources/otp_remote_data_source_impl.dart';

class OtpRemoteDataSourceImpl implements OtpRemoteDataSource {
  OtpRemoteDataSourceImpl({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Map<String, dynamic> get _publicRequestExtra => {
    AuthInterceptor.requiresAuthKey: false,
    AuthInterceptor.skipRefreshKey: true,
  };

  @override
  Future<void> verifyOtp({
    required String email,
    required String code,
  }) async {
    await _apiClient.post<Map<String, dynamic>>(
      '/auth/verify-email',
      data: {
        'email': email.trim().toLowerCase(),
        'code': code.trim(),
      },
      extra: _publicRequestExtra,
    );
  }

  @override
  Future<void> resendOtp({
    required String email,
  }) async {
    await _apiClient.post<Map<String, dynamic>>(
      '/auth/resend-verification',
      data: {
        'email': email.trim().toLowerCase(),
      },
      extra: _publicRequestExtra,
    );
  }
}
