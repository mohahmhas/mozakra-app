import 'package:e_store/core/router/routes.dart';
import 'package:e_store/core/shared/helpers/app_padding.dart';
import 'package:e_store/core/shared/helpers/spacing.dart';
import 'package:e_store/core/shared/widgets/app_button.dart';
import 'package:e_store/core/shared/widgets/title_app.dart';
import 'package:e_store/core/theme/tokens/app_spacing.dart';
import 'package:e_store/core/translations/locale_keys.dart';
import 'package:e_store/features/otp/presentation/cubit/otp_cubit.dart';
import 'package:e_store/features/otp/presentation/widgets/otp_input_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({required this.email, required this.emailSent, super.key});

  final String email;
  final bool emailSent;

  @override
  Widget build(BuildContext context) {
    return BlocListener<OtpCubit, OtpState>(
      listenWhen: (previous, current) =>
          previous.isVerified != current.isVerified ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.isVerified) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Email verified successfully.')),
            );

          GoRouter.of(context).go(Routes.login);
        }

        if (state.errorMessage.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      child: Scaffold(
        body: Padding(
          padding: AppPadding.screen,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxxl),

              TitleApp(),

              SizedBox(height: 24),

              Text(LocaleKeys.verify.tr()),

              SizedBox(height: 8),
              if (!emailSent)
                const Text(
                  'We could not send the verification code. Please resend it.',
                ),
              SizedBox(height: 8),
              OtpPinField(
                controller: PinInputController(),
                onChanged: (value) => {
                  context.read<OtpCubit>().updateCode(value),
                },
                onCompleted: (value) => {
                  context.read<OtpCubit>().updateCode(value),
                },
              ),
              verticalSpace(25),
              BlocBuilder<OtpCubit, OtpState>(
                buildWhen: (p, c) =>
                    p.secondsLeft != c.secondsLeft ||
                    p.canResend != c.canResend,
                builder: (context, state) {
                  return TextButton(
                    onPressed: state.canResend
                        ? () {
                            context.read<OtpCubit>().resendOtp();
                          }
                        : null,
                    child: Text(
                      state.canResend ? 'Resend Code' : '${state.secondsLeft}S',
                    ),
                  );
                },
              ),

              const Spacer(),
              BlocBuilder<OtpCubit, OtpState>(
                buildWhen: (previous, current) =>
                    previous.code != current.code ||
                    previous.isVerifying != current.isVerifying,
                builder: (context, state) {
                  return AppButton(
                    text: LocaleKeys.verify.tr(),
                    onPressed: () {
                      // GoRouter.of(context).push(Routes.otp);
                      context.read<OtpCubit>().verifyOtp();
                      if (state.isVerified) {
                        GoRouter.of(context).go(Routes.login);
                      }
                    },
                  );
                },
              ),
              verticalSpace(AppSpacing.space32),
            ],
          ),
        ),
      ),
    );
  }
}
