import 'package:e_store/features/auth/domain/usecases/logout_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit({required LogoutUseCase logoutUseCase})
    : _logoutUseCase = logoutUseCase,
      super(LogoutInitial());
  final LogoutUseCase _logoutUseCase;

  void logout() async {
    emit(LogoutLoading());
    try {
      await _logoutUseCase.call();
      emit(LogoutSuccess());
    } catch (e) {
      emit(LogoutFailure(errorMessage: e.toString()));
    }
  }
}
