import 'package:e_store/core/shared/helpers/extensions.dart';
import 'package:e_store/core/shared/input/app_input_config.dart';
import 'package:e_store/core/theme/app_text_styles.dart';
import 'package:e_store/core/theme/typography/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    this.config,
    this.controller,
    this.hintText,
    this.labelText,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.onTap,
    this.inputFormatters,
    this.contentPadding,
    this.fillColor,
    this.borderColor,
    this.focusNode,
    this.textCapitalization,
  });

  final AppInputConfig? config;

  final TextEditingController? controller;

  final String? hintText;
  final String? labelText;

  /// Explicit properties override config values.
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final bool obscureText;
  final bool enabled;
  final bool readOnly;

  final int maxLines;
  final int? minLines;

  final VoidCallback? onTap;

  final List<TextInputFormatter>? inputFormatters;

  final EdgeInsetsGeometry? contentPadding;

  final Color? fillColor;
  final Color? borderColor;

  final FocusNode? focusNode;

  final TextCapitalization? textCapitalization;

  @override
  State<AppTextFormField> createState() =>
      _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  late bool _obscureText;

  bool get _isPassword =>
      widget.obscureText || widget.config?.obscureText == true;

  @override
  void initState() {
    super.initState();
    _obscureText = _isPassword;
  }

  @override
  void didUpdateWidget(covariant AppTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);

    final wasPassword =
        oldWidget.obscureText ||
        oldWidget.config?.obscureText == true;

    if (wasPassword != _isPassword) {
      _obscureText = _isPassword;
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = widget.config;

    final keyboardType =
        widget.keyboardType ?? config?.keyboardType;

    final textInputAction =
        widget.textInputAction ?? config?.textInputAction;

    final validator =
        widget.validator ?? config?.validator;

    final inputFormatters =
        widget.inputFormatters ?? config?.inputFormatters;

    final textCapitalization =
        widget.textCapitalization ??
        config?.textCapitalization ??
        TextCapitalization.none;

    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      validator: validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      maxLines: _isPassword ? 1 : widget.maxLines,
      minLines: widget.minLines,
      obscureText: _obscureText,
      onTap: widget.onTap,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(
        hintText: widget.hintText,
        labelText: widget.labelText,
        hintStyle: AppTextTheme.light.bodyMedium?.copyWith(
          color: context.colors.onSurface.withValues(alpha: .5),
        ),
        labelStyle: AppTextTheme.light.bodyMedium,
        filled: true,
        fillColor: widget.fillColor ?? context.surface,
        prefixIcon: widget.prefixIcon,
        suffixIcon: _isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
              )
            : widget.suffixIcon,
      ).copyWith(
        fillColor: widget.fillColor ?? context.surface,
      ),
    );
  }
}
