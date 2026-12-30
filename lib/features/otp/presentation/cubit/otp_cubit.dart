import 'dart:async';
import 'package:e_store/features/otp/domain/usecases/resend_otpuse__case.dart';
import 'package:e_store/features/otp/domain/usecases/veryfy_otp_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit({
    required this.email,
    this.emailSent = true,
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
  }) : _verifyOtpUseCase = verifyOtpUseCase,
       _resendOtpUseCase = resendOtpUseCase,
       super(const OtpState()) {
    if (emailSent) {
      startTimer();
    } else {
      emit(state.copyWith(secondsLeft: 0, canResend: true));
    }
  }
  final bool emailSent;
  final String email;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;

  Timer? _timer;

  void startTimer() {
    _timer?.cancel();

    emit(state.copyWith(secondsLeft: 60, canResend: false));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }

      if (state.secondsLeft <= 1) {
        timer.cancel();
        emit(state.copyWith(secondsLeft: 0, canResend: true));
        return;
      }

      emit(state.copyWith(secondsLeft: state.secondsLeft - 1));
    });
  }

  void updateCode(String code) {
    emit(state.copyWith(code: code, errorMessage: ''));
  }

  Future<void> resendOtp() async {
    if (!state.canResend || state.isResending) return;

    emit(state.copyWith(isResending: true, errorMessage: ''));

    try {
      await _resendOtpUseCase.call(email: email);

      if (isClosed) return;

      // نبدأ الـ 60 ثانية بعد نجاح طلب إعادة الإرسال.
      startTimer();

      emit(state.copyWith(isResending: false));
    } catch (_) {
      if (isClosed) return;

      emit(
        state.copyWith(
          isResending: false,
          errorMessage: 'Failed to resend verification code. Please try again.',
        ),
      );
    }
  }

  Future<void> verifyOtp() async {
    if (state.isVerifying || state.isVerified) return;

    if (state.code.length != 6) {
      emit(
        state.copyWith(
          errorMessage: 'Please enter the complete verification code.',
        ),
      );
      return;
    }

    emit(state.copyWith(isVerifying: true, errorMessage: ''));

    try {
      await _verifyOtpUseCase.call(email: email, code: state.code.trim());

      if (isClosed) return;

      emit(state.copyWith(isVerifying: false, isVerified: true));
      
    } catch (_) {
      if (isClosed) return;

      emit(
        state.copyWith(
          isVerifying: false,
          errorMessage: 'Invalid or expired verification code.',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
