part of 'otp_cubit.dart';

class OtpState extends Equatable {
   final String code;
  final int secondsLeft;
  final bool canResend;
  final bool isVerifying;
  final bool isResending;
  final bool isVerified;
  final String errorMessage;

  const OtpState({
    this.code = '',
    this.secondsLeft = 60,
    this.canResend = false,
    this.isVerifying = false,
    this.isResending = false,
    this.isVerified = false,
    this.errorMessage = '',
  });

  bool get isValid => code.length == 6;

  OtpState copyWith({
    String? code,
    int? secondsLeft,
    bool? canResend,
    bool? isVerifying,
    bool? isResending,
    bool? isVerified,
    String? errorMessage, 
  }) {
    return OtpState(
      code: code ?? this.code,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      canResend: canResend ?? this.canResend,
      isVerifying: isVerifying ?? this.isVerifying,
      isResending: isResending ?? this.isResending,
      isVerified: isVerified ?? this.isVerified,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [code, secondsLeft, canResend, isVerifying, isResending, isVerified, errorMessage];
}
