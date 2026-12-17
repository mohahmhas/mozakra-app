import 'package:e_store/features/auth/domain/entities/register_result_entity.dart';
import 'package:e_store/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({required String email, required String password});

  Future<RegisterResultEntity> register({
    required String name,
    required String email,
    required String password,
  });
  Future<String> refreshToken();
  Future<void> logout();
  Future<UserEntity> getCurrentUser();
}
