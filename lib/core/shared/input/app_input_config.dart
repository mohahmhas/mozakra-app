import 'package:e_store/core/shared/helpers/app_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_input_formatters.dart';

class AppInputConfig {
  const AppInputConfig({
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
  });

  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final bool obscureText;

  /// Email field configuration.
  static final email = AppInputConfig(
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.next,
    validator: AppValidators.email,
  );

  /// Password field configuration.
  static final password = AppInputConfig(
    keyboardType: TextInputType.visiblePassword,
    textInputAction: TextInputAction.done,
    validator: AppValidators.password,
    obscureText: true,
  );

  /// Name field configuration.
  static final name = AppInputConfig(
    keyboardType: TextInputType.name,
    textInputAction: TextInputAction.next,
    textCapitalization: TextCapitalization.words,
    validator: AppValidators.name,
  );

  /// Phone field configuration.
  static final phone = AppInputConfig(
    keyboardType: TextInputType.phone,
    textInputAction: TextInputAction.next,
    inputFormatters: AppInputFormatters.digitsOnly,
    validator: AppValidators.phone,
  );

  /// Confirm password depends on the original password value.
  static AppInputConfig confirmPassword({
    required String password,
  }) {
    return AppInputConfig(
      keyboardType: TextInputType.visiblePassword,
      textInputAction: TextInputAction.done,
      obscureText: true,
      validator: (value) => AppValidators.confirmPassword(
        value: value,
        password: password,
      ),
    );
  }
}
