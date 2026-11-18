abstract final class AppValidators {
  static String? required(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  static String? email(String? value) {
    final requiredError = required(
      value,
      fieldName: 'Email',
    );

    if (requiredError != null) return requiredError;

    final emailRegex = RegExp(
      r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$',
    );

    if (!emailRegex.hasMatch(value!.trim())) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  static String? password(
    String? value, {
    int minLength = 8,
  }) {
    final requiredError = required(
      value,
      fieldName: 'Password',
    );

    if (requiredError != null) return requiredError;

    if (value!.length < minLength) {
      return 'Password must be at least $minLength characters';
    }

    return null;
  }

  static String? confirmPassword({
    required String? value,
    required String password,
  }) {
    final requiredError = required(
      value,
      fieldName: 'Confirm password',
    );

    if (requiredError != null) return requiredError;

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  static String? name(String? value) {
    final requiredError = required(
      value,
      fieldName: 'Name',
    );

    if (requiredError != null) return requiredError;

    if (value!.trim().length < 2) {
      return 'Name must contain at least 2 characters';
    }

    return null;
  }

  static String? phone(
    String? value, {
    int minLength = 10,
    int maxLength = 15,
  }) {
    final requiredError = required(
      value,
      fieldName: 'Phone number',
    );

    if (requiredError != null) return requiredError;

    final normalized = value!.replaceAll(RegExp(r'[\s\-()]'), '');

    if (!RegExp(r'^\+?\d+$').hasMatch(normalized)) {
      return 'Please enter a valid phone number';
    }

    final digitsCount = normalized.replaceAll('+', '').length;

    if (digitsCount < minLength || digitsCount > maxLength) {
      return 'Phone number length is invalid';
    }

    return null;
  }
}
