import 'package:e_store/core/router/routes.dart';
import 'package:e_store/core/shared/helpers/extensions.dart';
import 'package:e_store/core/shared/input/app_input_config.dart';
import 'package:e_store/core/shared/widgets/app_button.dart';
import 'package:e_store/core/shared/widgets/app_text_form_field.dart';
import 'package:e_store/core/shared/widgets/title_app.dart';
import 'package:e_store/core/theme/app_text_styles.dart';
import 'package:e_store/core/theme/tokens/app_colors.dart';
import 'package:e_store/core/theme/tokens/app_spacing.dart';
import 'package:e_store/core/translations/locale_keys.dart';
import 'package:e_store/features/auth/presentation/cubit/register_bloc/register_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  late final FocusNode _nameFocusNode;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();

    _nameFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();

    super.dispose();
  }

  void _submitRegister() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<RegisterCubit>().register(
      name: _nameController.text,
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  'Welcome ${state.user.name}, your account has been created successfully.',
                ),
              ),
            );

          //i want hide the snackbar after 2 seconds
          Future.delayed(const Duration(seconds: 2), () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          });

          if (state.user.verificationRequired) {
            final message = state.user.emailSent
                ? 'A verification email has been sent to ${state.user.email}. Please check your inbox and follow the instructions to verify your account.'
                : 'Your account has been created successfully. Please verify your email address to complete the registration process.';
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }

          context.go(
            Routes.otp,
            extra: {
              'email': state.user.email,
              'emailSent': state.user.emailSent,
            },
          ); // Navigate to verification screen and pass email
        }
        if (state is RegisterFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space20),
            child: BlocBuilder<RegisterCubit, RegisterState>(
              builder: (context, state) {
                final isLoading = state is RegisterLoading;
                return Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.xxl),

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

                      // Name
                      _buildFieldTitle(LocaleKeys.fullName.tr()),

                      const SizedBox(height: AppSpacing.space8),

                      AppTextFormField(
                        config: AppInputConfig.name,
                        hintText: LocaleKeys.enterYourName.tr(),
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        borderColor: AppColors.lightGrey,
                        controller: _nameController,
                        focusNode: _nameFocusNode,
                      ),

                      const SizedBox(height: AppSpacing.space24),

                      // Email
                      _buildFieldTitle(LocaleKeys.email.tr()),

                      const SizedBox(height: AppSpacing.space8),

                      AppTextFormField(
                        config: AppInputConfig.email,
                        hintText: 'example@email.com',
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        borderColor: AppColors.lightGrey,
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                      ),

                      const SizedBox(height: AppSpacing.space24),

                      // Password
                      _buildFieldTitle(LocaleKeys.password.tr()),

                      const SizedBox(height: AppSpacing.space8),

                      AppTextFormField(
                        config: AppInputConfig.password,
                        hintText: LocaleKeys.enterYourPassword.tr(),
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.next,
                        borderColor: AppColors.lightGrey,
                        obscureText: true,
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                      ),

                      const SizedBox(height: AppSpacing.space24),

                      // Confirm Password
                      _buildFieldTitle(LocaleKeys.confirmPassword.tr()),

                      const SizedBox(height: AppSpacing.space8),
                      AppTextFormField(
                        config: AppInputConfig.password,
                        hintText: LocaleKeys.enterYourPassword.tr(),
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        borderColor: AppColors.lightGrey,
                        obscureText: true,
                        controller: _confirmPasswordController,
                        focusNode: _confirmPasswordFocusNode,
                      ),

                      const SizedBox(height: AppSpacing.space32),

                      // Register button will be connected to RegisterCubit later.
                      AppButton(
                        text: LocaleKeys.register.tr(),
                        onPressed: isLoading ? null : _submitRegister,
                      ),
                      const SizedBox(height: AppSpacing.space24),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.title18SemiBlod.copyWith(color: context.textPrimary),
    );
  }
}
