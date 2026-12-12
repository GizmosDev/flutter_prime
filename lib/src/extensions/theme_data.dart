library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

// ignore: unused_import
import 'package:flutter_prime/flutter_prime.dart';

/// Helpers for using a Material [ThemeData] with Cupertino widgets.
extension ThemeDataPrime on ThemeData {
  /// Return a [CupertinoThemeData] built from this theme's brightness, [ColorScheme] and [TextTheme],
  /// so Cupertino widgets match the Material theme.
  CupertinoThemeData get cupertinoThemeData {
    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: colorScheme.primary,
      primaryContrastingColor: colorScheme.onPrimary,
      textTheme: CupertinoTextThemeData(
        primaryColor: colorScheme.primary,
        textStyle: textTheme.bodyMedium,
        actionTextStyle: textTheme.displaySmall,
        tabLabelTextStyle: textTheme.titleSmall,
        navTitleTextStyle: textTheme.titleSmall,
        navLargeTitleTextStyle: textTheme.titleMedium,
        navActionTextStyle: textTheme.titleSmall,
        pickerTextStyle: textTheme.displaySmall,
        dateTimePickerTextStyle: textTheme.displaySmall,
      ),
      barBackgroundColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }
}
