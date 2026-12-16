import 'package:e_store/core/enums/user_rols.dart';
import 'package:e_store/features/auth/domain/entities/user_entity.dart';
import 'package:e_store/features/auth/domain/usecases/register_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required RegisterUseCase registerUseCase})
    : _registerUseCase = registerUseCase,
      super(RegisterInitial());
  final RegisterUseCase _registerUseCase;
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    try {
      final user = await _registerUseCase.call(
        name: name,
        email: email,
        password: password,
      );
      // UserEntity user = UserEntity(
      //   id: '1',
      //   name: name,
      //   email: email,
      //   role: UserRole.student,
      //   avatar: name[0].toUpperCase(),
      //   bio: 'Student at E-Store',
      // );
      emit(RegisterSuccess(user: user));
    } catch (_) {
      emit(
        const RegisterFailure(
          message: 'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
