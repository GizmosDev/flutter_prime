// ignore_for_file: avoid_print

import 'dart:math';

import 'package:material_ui/material_ui.dart';

// ignore: unused_import
import 'package:flutter_prime/flutter_prime.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ThemeDataPrime Tests', () {
    setUp(() {});

    // WCAG contrast ratio between two colours.
    double contrast(Color a, Color b) {
      final la = a.computeLuminance();
      final lb = b.computeLuminance();
      return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
    }

    final seeds = [const Color(0xff3366cc), const Color(0xffc4f15f), const Color(0xffcc3366), const Color(0xff222222)];

    for (final brightness in Brightness.values) {
      for (final seed in seeds) {
        test('cupertinoThemeData nav bar is readable (${brightness.name}, ${seed.toHex()})', () {
          final theme = ThemeData(colorSchemeSeed: seed, brightness: brightness);
          final cupertino = theme.cupertinoThemeData;
          final bar = cupertino.barBackgroundColor;
          final text = cupertino.textTheme;

          expect(bar, theme.colorScheme.surfaceContainer);
          expect(contrast(text.navTitleTextStyle.color!, bar), greaterThanOrEqualTo(4.5));
          expect(contrast(text.navLargeTitleTextStyle.color!, bar), greaterThanOrEqualTo(4.5));
          expect(contrast(text.navActionTextStyle.color!, bar), greaterThanOrEqualTo(3.0));
        });
      }

      test('cupertinoThemeData uses Cupertino text sizes for actions and pickers (${brightness.name})', () {
        final text = ThemeData(brightness: brightness).cupertinoThemeData.textTheme;

        expect(text.actionTextStyle.fontSize, 17);
        expect(text.pickerTextStyle.fontSize, 21);
        expect(text.dateTimePickerTextStyle.fontSize, 21);
      });

      test('cupertinoThemeData keeps the brightness and primary colour (${brightness.name})', () {
        final theme = ThemeData(colorSchemeSeed: const Color(0xff3366cc), brightness: brightness);
        final cupertino = theme.cupertinoThemeData;

        expect(cupertino.brightness, brightness);
        expect(cupertino.primaryColor, theme.colorScheme.primary);
        expect(cupertino.scaffoldBackgroundColor, theme.colorScheme.surface);
      });
    }

    test('Misc Tests', () {
      //
      const base = Typography.blackCupertino;
      const second = Typography.englishLike2021;

      const bodyColor = Color(0xffff0000);
      const displayColor = Color(0xff0000ff);

      print('colors:');
      print('      bodyColor - $bodyColor');
      print('      displayColor - $displayColor');

      print('base:');
      print('      displayLarge - ${base.displayLarge?.color}');
      print('      displaySmall - ${base.displaySmall?.color}');
      print('      bodyLarge    - ${base.bodyLarge?.color}');
      print('      bodySmall    - ${base.bodySmall?.color}');

      print('second:');
      print('      displayLarge - ${second.displayLarge?.color}');
      print('      displaySmall - ${second.displaySmall?.color}');
      print('      bodyLarge    - ${second.bodyLarge?.color}');
      print('      bodySmall    - ${second.bodySmall?.color}');

      final merged = base.merge(second);

      print('merged:');
      print('      displayLarge - ${merged.displayLarge?.color}');
      print('      displaySmall - ${merged.displaySmall?.color}');
      print('      bodyLarge    - ${merged.bodyLarge?.color}');
      print('      bodySmall    - ${merged.bodySmall?.color}');

      final merged2 = second.merge(base);

      print('merged2:');
      print('      displayLarge - ${merged2.displayLarge?.color}');
      print('      displaySmall - ${merged2.displaySmall?.color}');
      print('      bodyLarge    - ${merged2.bodyLarge?.color}');
      print('      bodySmall    - ${merged2.bodySmall?.color}');

      final applied = merged.apply(
        fontFamily: 'Verdana',
        bodyColor: bodyColor,
        displayColor: displayColor,
      );

      print('applied:');
      print('      displayLarge - ${applied.displayLarge?.color}');
      print('      displaySmall - ${applied.displaySmall?.color}');
      print('      bodyLarge    - ${applied.bodyLarge?.color}');
      print('      bodySmall    - ${applied.bodySmall?.color}');

      final combined = second
          .merge(base)
          .apply(
            fontFamily: 'Verdana',
            bodyColor: bodyColor,
            displayColor: displayColor,
          );

      print('combined:');
      print('      displayLarge - ${combined.displayLarge?.color}');
      print('      displaySmall - ${combined.displaySmall?.color}');
      print('      bodyLarge    - ${combined.bodyLarge?.color}');
      print('      bodySmall    - ${combined.bodySmall?.color}');
    });
  });
}
