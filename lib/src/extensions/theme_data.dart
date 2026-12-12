library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

// ignore: unused_import
import 'package:flutter_prime/flutter_prime.dart';

/// Helpers for using a Material [ThemeData] with Cupertino widgets.
extension ThemeDataPrime on ThemeData {
  /// Return a [CupertinoThemeData] built from this theme's brightness, [ColorScheme] and [TextTheme],
  /// so Cupertino widgets match the Material theme.
  ///
  /// The navigation bar uses [ColorScheme.surfaceContainer], like iOS's neutral bars, with
  /// [ColorScheme.onSurface] titles and [ColorScheme.primary] actions, so it stays readable when it fills in on
  /// scroll. Action and picker text use Cupertino's default sizes (17 and 21 points).
  CupertinoThemeData get cupertinoThemeData {
    final onSurface = colorScheme.onSurface;

    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: colorScheme.primary,
      primaryContrastingColor: colorScheme.onPrimary,
      textTheme: CupertinoTextThemeData(
        primaryColor: colorScheme.primary,
        textStyle: textTheme.bodyMedium,
        actionTextStyle: textTheme.bodyLarge?.copyWith(fontSize: 17, color: colorScheme.primary),
        tabLabelTextStyle: textTheme.titleSmall,
        navTitleTextStyle: textTheme.titleSmall?.copyWith(color: onSurface),
        navLargeTitleTextStyle: textTheme.titleMedium?.copyWith(color: onSurface),
        navActionTextStyle: textTheme.titleSmall?.copyWith(color: colorScheme.primary),
        pickerTextStyle: textTheme.bodyLarge?.copyWith(fontSize: 21, color: onSurface),
        dateTimePickerTextStyle: textTheme.bodyLarge?.copyWith(fontSize: 21, color: onSurface),
      ),
      barBackgroundColor: colorScheme.surfaceContainer,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }
}
