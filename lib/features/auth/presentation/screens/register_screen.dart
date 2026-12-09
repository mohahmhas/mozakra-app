import 'package:e_store/core/shared/helpers/extensions.dart';
import 'package:e_store/core/shared/widgets/app_text_form_field.dart';
import 'package:e_store/core/shared/widgets/title_app.dart';
import 'package:e_store/core/theme/app_text_styles.dart';
import 'package:e_store/core/theme/tokens/app_colors.dart';
import 'package:e_store/core/theme/tokens/app_spacing.dart';
import 'package:e_store/core/translations/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxxl),

              const Center(child: TitleApp()),
              const SizedBox(height: AppSpacing.space32),
              Text(
                LocaleKeys.welcomeBack.tr(),
                style: AppTextStyles.headlineLarge.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(
                LocaleKeys.loginToContinue.tr(),
                style: AppTextStyles.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.space32),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        Text(
                          LocaleKeys.confirmPassword.tr(),
                          style: AppTextStyles.title18SemiBlod.copyWith(
                            color: context.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space8),
                        AppTextFormField(
                          hintText: LocaleKeys.enterYourPassword.tr(),
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          borderColor: AppColors.lightGrey,
                          controller: _passwordController,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.space16),
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        Text(
                          LocaleKeys.confirmPassword.tr(),
                          style: AppTextStyles.title18SemiBlod.copyWith(
                            color: context.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space8),
                        AppTextFormField(
                          hintText: LocaleKeys.enterYourPassword.tr(),
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          borderColor: AppColors.lightGrey,
                          controller: _passwordController,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.space24),
              Text(
                LocaleKeys.emailOrPhoneNumber.tr(),
                style: AppTextStyles.title18SemiBlod.copyWith(
                  color: context.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              AppTextFormField(
                hintText: 'example@email.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                borderColor: AppColors.lightGrey,
                controller: _emailController,
              ),
              const SizedBox(height: AppSpacing.space24),

              Text(
                LocaleKeys.password.tr(),
                style: AppTextStyles.title18SemiBlod.copyWith(
                  color: context.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              AppTextFormField(
                hintText: LocaleKeys.enterYourPassword.tr(),
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                borderColor: AppColors.lightGrey,
                obscureText: true,
                controller: _passwordController,
              ),
              const SizedBox(height: AppSpacing.space24),
              Text(
                LocaleKeys.confirmPassword.tr(),
                style: AppTextStyles.title18SemiBlod.copyWith(
                  color: context.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              AppTextFormField(
                hintText: LocaleKeys.enterYourPassword.tr(),
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                borderColor: AppColors.lightGrey,
                obscureText: true,
                controller: _passwordController,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
