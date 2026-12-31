import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:e_store/core/device/device_info_service.dart';
import 'package:e_store/core/device/device_info_service_impl.dart';
import 'package:e_store/core/network/api_client.dart';
import 'package:e_store/core/network/interceptors/auth_interceptor.dart';
import 'package:e_store/core/network/interceptors/logging_interceptor.dart';
import 'package:e_store/core/storage/secure_storage_service.dart';
import 'package:e_store/features/app/presentation/logic/cubit_localization/localization_cubit.dart';
import 'package:e_store/features/app/presentation/logic/cubit_theme/theme_cubit.dart';
import 'package:e_store/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:e_store/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:e_store/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:e_store/features/auth/domain/repositories/auth_repository.dart';
import 'package:e_store/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:e_store/features/auth/domain/usecases/login_use_case.dart';
import 'package:e_store/features/auth/domain/usecases/logout_use_case.dart';
import 'package:e_store/features/auth/domain/usecases/refresh_token_use_case.dart';
import 'package:e_store/features/auth/domain/usecases/register_use_case.dart';
import 'package:e_store/features/auth/presentation/cubit/login_bloc/login_cubit.dart';
import 'package:e_store/features/auth/presentation/cubit/logout_bloc/logout_cubit.dart';
import 'package:e_store/features/auth/presentation/cubit/register_bloc/register_cubit.dart';
import 'package:e_store/features/course/presentation/cubit/course_cubit.dart';
import 'package:e_store/features/details_course/presentation/cubit/course_details_cubit.dart';
import 'package:e_store/features/main_layout/presentation/cubit/cubit/bottom_nav_cubit.dart';
import 'package:e_store/features/onboarding_completed/presentation/cubit/onboarding_cubit.dart';
import 'package:e_store/features/otp/data/datasources/otp_remote_data_source.dart';
import 'package:e_store/features/otp/data/datasources/otp_remote_data_source_impl.dart';
import 'package:e_store/features/otp/data/repositories/otp_repository_impl.dart';
import 'package:e_store/features/otp/domain/repositories/otp_repository.dart';
import 'package:e_store/features/otp/domain/usecases/resend_otpuse__case.dart';
import 'package:e_store/features/otp/domain/usecases/veryfy_otp_use_case.dart';
import 'package:e_store/features/otp/presentation/cubit/otp_cubit.dart';
import 'package:e_store/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';

final GetIt getIt = GetIt.instance;

const String apiBaseUrl = 'http://localhost:3000/api/v1';

Future<void> setupGetIt() async {
  /// CORE
  _registerNetwork();

  /// SERVICES
  _registerServices();

  /// DATASOURCES
  _registerDataSources();

  _otpDataSources();

  /// REPOSITORIES
  _registerRepositories();

  _otpRepositories();

  //UseCases
  _registerUseCases();

  /// BLOCS
  _registerBlocs();
}

void _registerBlocs() {
  // App level
  getIt.registerLazySingleton(() => ThemeCubit());

  getIt.registerLazySingleton(() => LocalizationCubit());
  // Feature level
  getIt.registerFactory(() => LoginCubit(loginUseCase: getIt<LoginUseCase>()));
  getIt.registerFactory(
    () => RegisterCubit(registerUseCase: getIt<RegisterUseCase>()),
  );
  getIt.registerFactory(
    () => LogoutCubit(logoutUseCase: getIt<LogoutUseCase>()),
  );

  getIt.registerFactoryParam<OtpCubit, String, bool>(
  (email, emailSent) => OtpCubit(
    email: email,
    emailSent: emailSent,
    verifyOtpUseCase: getIt<VerifyOtpUseCase>(),
    resendOtpUseCase: getIt<ResendOtpUseCase>(),
  ),
);
  getIt.registerFactory(() => BottomNavCubit());
  getIt.registerFactory(() => CourseDetailsCubit());
  getIt.registerFactory(() => CourseCubit());
  getIt.registerFactory(() => SplashCubit());
  getIt.registerFactory(() => OnboardingCubit());
}

void _registerServices() {
  getIt.registerLazySingleton<DeviceInfoService>(
    () => DeviceInfoServiceImpl(secureStorage: getIt<SecureStorageService>()),
  );
}

void _registerRepositories() {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      secureStorage: getIt<SecureStorageService>(),
      deviceInfoService: getIt<DeviceInfoService>(),
    ),
  );
}

void _registerDataSources() {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: getIt<ApiClient>()),
  );
}

void _otpDataSources() {
  getIt.registerLazySingleton<OtpRemoteDataSource>(
    () => OtpRemoteDataSourceImpl(apiClient: getIt<ApiClient>()),
  );
}

void _otpRepositories() {
  getIt.registerLazySingleton<OtpRepository>(
    () => OtpRepositoryImpl(remoteDataSource: getIt<OtpRemoteDataSource>()),
  );
}

Future<void> _registerNetwork() async {
  // Secure Storage
  getIt.registerLazySingleton<SecureStorageService>(SecureStorageService.new);
  final appDirectory = await getApplicationDocumentsDirectory();
  getIt.registerLazySingleton<PersistCookieJar>(
    () => PersistCookieJar(
      storage: FileStorage('${appDirectory.path}/.cookies/'),
    ),
  );
  // Dio
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: apiBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        responseType: ResponseType.json,
      ),
    );
    dio.interceptors.add(CookieManager(getIt<PersistCookieJar>()));
    dio.interceptors.add(
      AuthInterceptor(dio: dio, secureStorage: getIt<SecureStorageService>()),
    );
    // Logging
    assert(() {
      dio.interceptors.add(LoggingInterceptor(enabled: true));
      return true;
    }());
    return dio;
  });

  // API Client
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(dio: getIt<Dio>()));
}

void _registerUseCases() {
  getIt.registerLazySingleton(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => RegisterUseCase(repository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => LogoutUseCase(repository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetCurrentUserUseCase(repository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => RefreshTokenUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton(
    () => ResendOtpUseCase(repository: getIt<OtpRepository>()),
  );
  getIt.registerLazySingleton(
    () => VerifyOtpUseCase(repository: getIt<OtpRepository>()),
  );
}
