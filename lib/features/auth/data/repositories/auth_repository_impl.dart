import 'package:e_store/core/device/device_info_service.dart';
import 'package:e_store/core/storage/secure_storage_service.dart';
import 'package:e_store/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:e_store/features/auth/data/models/login_request_model.dart';
import 'package:e_store/features/auth/data/models/register_request_model.dart';
import 'package:e_store/features/auth/domain/entities/register_result_entity.dart';
import 'package:e_store/features/auth/domain/entities/user_entity.dart';
import 'package:e_store/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorage;
  final DeviceInfoService _deviceInfoService;
  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureStorageService secureStorage,
    required DeviceInfoService deviceInfoService,
  }) : _remoteDataSource = remoteDataSource,
       _secureStorage = secureStorage,
       _deviceInfoService = deviceInfoService;
  @override
  Future<UserEntity> getCurrentUser() async {
    final response = await _remoteDataSource.getCurrentUser();
    return response.toEntity();
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final request = LoginRequestModel(
      email: email,
      password: password,
      device: await _deviceInfoService.getDeviceMetadata(),
    );
    final response = await _remoteDataSource.login(request);
    await _secureStorage.saveAccessToken(response.accessToken);
    return response.user.toEntity();
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();

      await _secureStorage.deleteAccessToken();
    } finally {
      await _secureStorage.deleteAccessToken();
    }
  }

  @override
  Future<String> refreshToken() async {
    final response = await _remoteDataSource.refreshToken();
    await _secureStorage.saveAccessToken(response.accessToken);
    return response.accessToken;
  }

  @override
  Future<RegisterResultEntity> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final deviceMetadata = await _deviceInfoService.getDeviceMetadata();
    final request = RegisterRequestModel(
      name: name,
      email: email,
      password: password,
      device: deviceMetadata,
    );
    final response = await _remoteDataSource.register(request);

    return RegisterResultEntity(
      id: response.user.id,
      name: response.user.name,
      email: response.user.email,
      verificationRequired: response.verificationRequired,
      emailSent: response.emailSent,
    );
  }
}
