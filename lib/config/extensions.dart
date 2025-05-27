import 'package:firebase_auth/firebase_auth.dart'
    show FirebaseAuthException, FirebaseException;
import 'package:flutter/material.dart';
import 'package:player/config/theme.dart';

extension ContextExtensions on BuildContext {
  bool get isMobile => MediaQuery.of(this).size.width < 600;
  bool get isTablet =>
      MediaQuery.of(this).size.width >= 600 &&
      MediaQuery.of(this).size.width < 1200;
  bool get isDesktop => MediaQuery.of(this).size.width >= 1200;
  bool get isLarge => MediaQuery.of(this).size.width >= 1920;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// show snackbbar
  void showSnackbar(
    dynamic message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    final snackBar = SnackBar(
      duration: duration,
      clipBehavior: Clip.none,
      backgroundColor:
          message is String ? ColorConstants.primary : Colors.transparent,
      content: message is String ? Text(message) : (message as Widget),
    );
    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }

  /// text styles
  TextTheme get textTheme => Theme.of(this).textTheme;

  TextStyle get displayLarge => textTheme.displayLarge!;
  TextStyle get displayMedium => textTheme.displayMedium!;
  TextStyle get displaySmall => textTheme.displaySmall!;

  TextStyle get headlineLarge => textTheme.headlineLarge!;
  TextStyle get headlineMedium => textTheme.headlineMedium!;
  TextStyle get headlineSmall => textTheme.headlineSmall!;

  TextStyle get titleLarge => textTheme.titleLarge!;
  TextStyle get titleMedium => textTheme.titleMedium!;
  TextStyle get titleSmall => textTheme.titleSmall!;

  TextStyle get bodyLarge => textTheme.bodyLarge!;
  TextStyle get bodyMedium => textTheme.bodyMedium!;
  TextStyle get bodySmall => textTheme.bodySmall!;

  TextStyle get labelLarge => textTheme.labelLarge!;
  TextStyle get labelMedium => textTheme.labelMedium!;
  TextStyle get labelSmall => textTheme.labelSmall!;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Pushes a new screen onto the navigation stack
  Future<T?> push<T>(Widget screen) =>
      Navigator.of(this).push(MaterialPageRoute(builder: (_) => screen));

  /// Replaces the current screen with a new one
  Future<T?> pushReplacement<T>(Widget screen) => Navigator.of(
    this,
  ).pushReplacement(MaterialPageRoute(builder: (_) => screen));

  /// Pops the current screen
  void pop<T extends Object?>([T? result]) => Navigator.of(this).pop(result);
}

extension StringExtensions on String {
  String get initialLetters =>
      isNotEmpty
          ? trim().split(' ').map((l) => l[0]).take(2).join().toUpperCase()
          : '';
  String get capitalize {
    return isNotEmpty
        ? trim()
            .split(' ')
            .map(
              (e) =>
                  e.isNotEmpty ? '${e[0].toUpperCase()}${e.substring(1)}' : '',
            )
            .join(' ')
        : '';
  }

  bool get isEmail =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);

  bool get isPhoneNumber => RegExp(r'^\d{10}$').hasMatch(this);

  String toCamelCase() {
    final words = trim().split(RegExp(r'\s+'));
    if (words.isEmpty) return '';

    return words
        .asMap()
        .entries
        .map((entry) {
          final index = entry.key;
          final word = entry.value;
          if (index == 0) {
            return word.toLowerCase();
          }
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join('');
  }
}

extension FirebaseErrorHandler on dynamic {
  String get firebaseErrorMessage {
    if (this is FirebaseAuthException) {
      return (this as FirebaseAuthException).message ??
          "An unknown authentication error occurred.";
    } else if (this is FirebaseException) {
      return (this as FirebaseException).message ??
          "Something went wrong with Firebase!";
    } else {
      return "Unexpected error: ${toString()}";
    }
  }
}
