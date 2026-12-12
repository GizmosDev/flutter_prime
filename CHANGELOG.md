## 0.0.1-alpha.1 - 2022/12/08

* Initial pre-release

## 0.0.1-alpha.2 - 2022/12/14

### Additions:

#### Widgets:
  * `EmptyView`: a view with no content that takes up no space. A quick way to end a widget tree, or used as a placeholder druing development.
  * `EmptyIcon`: an invisible icon, that does take up space. Useful for spacing out groups of icon buttons.

#### Extensions:
  * `BrightnessPrime`:
    * `platformBrightness`: Static method that returns the device's current `Brightness` setting.
    * `isPlatformBrightness`: Instance method that returns a `bool` indicating whether the instance matches the device's current `Brightness` setting or not. Useful for quickly determining if you should toggle the current theme.
  * `ThemeDataPrime`:
    * `cupertinoThemeData`: Build a `CupertinoThemeData` object based on a `ThemeData`.

## 0.0.1-alpha.3 - 2023/04/18

### Additions:

#### Extensions:
  * `ColorPrime`:
    * `filter`: Instance method that returns a [ColorFilter] with the specified [BlendMode].
    * `darken`: Instance method that returns [Color] that is darker by either a specified amount or percentage.
    * `lighten`: Instance method that returns [Color] that is lighter by either a specified amount or percentage.

## 0.0.1-alpha.4 - 2024/02/12

### Notes:
  * Renamed the `build.sh` script to `prebuild.sh` to be more accurate.

## 0.0.1-alpha.5 - 2024/06/14

### Additions:

#### Extensions:
  * `ColorPrime`:
    * `random`: Instance method that returns a randomized [Color].

## 0.1.0-alpha.6 - 2025/05/15

### Notes:
  * Updated required SDK version: `>=3.6.0 <4.0.0`
  * Updated required Flutter version: `>=3.27.0`
  * Updated dependencies
  * Updated various deprecated API's to their current replacements
  * Updated build scripts (Gradle etc)

## 0.2.0 - 2025/05/30

### Notes:
  * Bumped dependencies
  * Dropped `-alpha` pre-release tag in the version number

## 0.3.0 - 2025/10/15

### Notes:
  * Updated required SDK version: `>=3.8.0 <4.0.0`
  * Bumped dependencies

## 0.4.0 - 2026/12/12

### Breaking Changes:
  * Migrated from `package:flutter/material.dart` and `package:flutter/cupertino.dart` (deprecated in Flutter 3.50) to the [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) packages. Their types are copies, not re-exports, so extensions such as `ThemeDataPrime` and `ColorPrime` now apply to `material_ui` / `cupertino_ui` types. Apps must migrate to `material_ui` / `cupertino_ui` at the same time. See the README's migration note.
  * Removed the unused `GizmosDevFlutterPrime` class.

### Fixes:
  * `ThemeDataPrime.cupertinoThemeData`: the navigation bar now uses `colorScheme.surfaceContainer` (a neutral bar, as on iOS) with `onSurface` titles and `primary` actions. It used to fill with `colorScheme.primary` while keeping `onSurface` text, which made the title almost unreadable once the bar filled in on scroll.
  * `ThemeDataPrime.cupertinoThemeData`: action, picker and date/time picker text now use Cupertino's default sizes (17, 21 and 21 points) instead of `displaySmall` (about 36 points), which made plain `CupertinoButton`s and pickers huge.

### Notes:
  * Raised the minimum versions: Dart SDK `>=3.14.0 <4.0.0` and Flutter `>=3.50.0`
  * Added dependencies: `material_ui: ^1.11.1`, `cupertino_ui: ^1.1.7`
  * `prime` is now a dev dependency only (used by the tests), bumped to `^0.4.0`
  * The example app is now a tour of every extension and widget, in either the Material or the Cupertino look
  * The README's Usage section now documents each extension and widget
  * The example's desktop app is now named `flutter_prime_example`. If you've built the example before, run `flutter clean` in `example/` first, or CMake fails on the old binary name
