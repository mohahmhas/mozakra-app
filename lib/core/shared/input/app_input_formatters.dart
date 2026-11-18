import 'package:flutter/services.dart';

abstract final class AppInputFormatters {
  /// Allows digits only.
  static final List<TextInputFormatter> digitsOnly = [
    FilteringTextInputFormatter.digitsOnly,
  ];

  /// Allows English and Arabic letters and spaces.
  static final List<TextInputFormatter> lettersAndSpaces = [
    FilteringTextInputFormatter.allow(
      RegExp(r'[a-zA-Z\u0600-\u06FF\s]'),
    ),
  ];

  /// Allows English letters, Arabic letters, digits and spaces.
  static final List<TextInputFormatter> nameCharacters = [
    FilteringTextInputFormatter.allow(
      RegExp(r'[a-zA-Z\u0600-\u06FF0-9\s]'),
    ),
  ];
}
