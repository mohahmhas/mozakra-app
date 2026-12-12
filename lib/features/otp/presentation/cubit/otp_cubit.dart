import 'package:e_store/features/otp/domain/usecases/resend_otpuse__case.dart';
import 'package:e_store/features/otp/domain/usecases/veryfy_otp_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit( this.email,  this.verifyOtpUseCase,  this.resendOtpUseCase) : super(OtpState());
  Timer? _timer;
   final String email;
  final VerifyOtpUseCase verifyOtpUseCase;
  final ResendOtpUseCase resendOtpUseCase;
  void startTimer() {
    _timer?.cancel();

    emit(state.copyWith(secondsLeft: 60, canResend: false));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final seconds = state.secondsLeft;

      if (seconds <= 1) {
        timer.cancel();

        emit(state.copyWith(secondsLeft: 0, canResend: true));

        return;
      }

      emit(state.copyWith(secondsLeft: seconds - 1));
    });
  }

  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  Future<void> resendOtp() async {
    startTimer();

    // call api
  }

  Future<void> verifyOtp() async {
    // call api
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
