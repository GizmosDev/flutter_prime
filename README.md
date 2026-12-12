# flutter_prime

[![badge-pubdev]][pub.dev]
[![badge-repo]][repo]
![github-stars][]

![badge-platforms][]
[![badge-language]][dart.dev]
[![badge-flutter]][flutter.dev]
[![badge-license]][license]

[![badge-sponsors]][cerebral-gardens]
[![badge-githubsponsors]][github-davewoodcom]
[![badge-patreon]][patreon-davewoodx]

[![badge-mastodon]][mastodon-davewoodx]
[![badge-twitter]][twitter-davewoodx]
[![badge-twitter-gizmosdev]][twitter-gizmosdev]

A library of useful, reusable, methods and extensions for Flutter. For plain Dart, see its companion package [prime](https://pub.dev/packages/prime).


## Requirements

| | Minimum |
|---|---|
| Dart SDK | `>=3.14.0 <4.0.0` |
| Flutter | `>=3.50.0` |
| [`material_ui`](https://pub.dev/packages/material_ui) | `^1.11.1` |
| [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) | `^1.1.7` |

To build the included example app on Android you need Gradle 9.5.0, Android Gradle Plugin 9.3.3, Kotlin 2.4.20
(Built-in Kotlin) and JDK 17 or later. The app targets Android SDK 36, with a minimum of SDK 29. On iOS the example
targets iOS 15.0 or later, and on macOS 12.0 or later.

Apps still on `package:flutter/material.dart` / `package:flutter/cupertino.dart`, or on a Flutter version before 3.50,
should use `flutter_prime: ^0.3.0` (Flutter 3.27+, Dart 3.8+).

### Supported platforms

| Platform | Supported |
|---|---|
| Android | ✅ |
| iOS | ✅ |
| Linux | ✅ |
| macOS | ✅ |
| Windows | ✅ |
| Web | ✅ |

Tested on every platform: the example app built and run with Flutter 3.50 on Android, iOS, Linux, macOS, Windows
and the web (JavaScript and WebAssembly).


## Installation

To use this package, add `flutter_prime` as a [dependency in your pubspec.yaml file](https://dart.dev/guides/packages).

```yaml
dependencies:
  flutter_prime: ^0.4.0
```


## Migrating to 0.4.0 (Flutter 3.50)

Flutter 3.50 deprecates `package:flutter/material.dart` and `package:flutter/cupertino.dart` in favour of the [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) packages. Those packages contain copies of the widgets and types, not re-exports, so (for example) `material_ui`'s `ThemeData` is a different type from `flutter/material`'s.

From version 0.4.0, `flutter_prime` is built on `material_ui` / `cupertino_ui`. Move your app to them at the same time as you upgrade, or extensions such as `ThemeDataPrime.cupertinoThemeData` won't apply to your types:

```dart
// Before
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// After
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
```

If you need to stay on the old libraries, keep using `flutter_prime: ^0.3.0`.


## Import the library

```dart
import 'package:flutter_prime/flutter_prime.dart';
```


## Usage

`flutter_prime` adds extension methods to Flutter's `Color`, `Brightness` and `ThemeData` types, plus two small
widgets. Once the library is imported, the extensions are available on any value of those types. For a runnable tour of
everything below, see the [example app](example/lib/main.dart).

### Colors

```dart
final blue = ColorPrime.fromHex('#3366cc');       // Color(0xff3366cc) (the leading # is optional)
ColorPrime.fromHex('803366cc');                   // Color(0x803366cc) (8 digits include the alpha)
ColorPrime.random();                              // a random opaque colour
ColorPrime.random(alpha: 0.5);                    // a random colour at 50% opacity

blue.toHex();                                     // '#ff3366cc'
blue.toHex(includeAlpha: false);                  // '#3366cc'
blue.toHex(leadingHashSign: false);               // 'ff3366cc'

blue.darken(percent: 20);                         // #2952a3 (moves each channel 20% toward black)
blue.lighten(percent: 20);                        // #5c85d6 (moves each channel 20% toward white)
blue.darken(amount: 0.1);                         // lowers the HSL lightness by 0.1
blue.lighten(amount: 0.1);                        // raises the HSL lightness by 0.1
```

`darken` and `lighten` take either a `percent` from 1 to 100 or an `amount` from 0 to 1.

`filter` returns a `ColorFilter`, which tints a widget such as an icon or image (`BlendMode.srcIn` by default):

```dart
ColorFiltered(
  colorFilter: blue.filter(),
  child: Image.asset('assets/logo.png'),
);
```

### Brightness

```dart
BrightnessPrime.platformBrightness;               // the device's current light or dark setting, no BuildContext needed
Brightness.dark.isPlatformBrightness;             // true when the device is in dark mode
```

### Cupertino themes

`cupertinoThemeData` builds a `CupertinoThemeData` from a Material `ThemeData`, so an app that can show either look
keeps the same colours and text styles in both:

```dart
final theme = ThemeData(colorSchemeSeed: blue);

MaterialApp(theme: theme, home: const HomePage());
CupertinoApp(theme: theme.cupertinoThemeData, home: const HomePage());
```

### Widgets

`EmptyView` takes up no space. Use it to end a widget tree, or where a widget is required but there's nothing to show:

```dart
showDetails ? const DetailsCard() : const EmptyView();
```

`EmptyIcon` is invisible but takes up the same space as an icon. Use it to space out groups of icon buttons:

```dart
Row(
  children: [
    IconButton(icon: const Icon(Icons.undo), onPressed: undo),
    IconButton(icon: const Icon(Icons.redo), onPressed: redo),
    const EmptyIcon(),
    IconButton(icon: const Icon(Icons.delete), onPressed: delete),
  ],
);
```


## Check dependencies

You can check for missing, under-promoted, over-promoted, and unused dependencies using the [`dependency_validator`](https://pub.dev/packages/dependency_validator) package. Install it once, globally:

```shell
dart pub global activate dependency_validator
```

Then run it from the package folder:

```shell
dart pub global run dependency_validator
```

You can upgrade dependencies with the following commands:

```shell
flutter pub upgrade
flutter pub outdated
flutter pub upgrade --major-versions
```

The steps required will depend on details provided by those commands.


## Linting

We use Dart's standard formatter with a line width of 160 characters, set by `page_width` in `analysis_options.yaml`. VS Code formats your Dart files automatically if you have format-on-save turned on. Otherwise, run this command, which picks up the line width from `analysis_options.yaml`:

```shell
dart format .
```

We also use [`yamllint`](https://github.com/adrienverge/yamllint) to keep our `.yaml` files neat and correct. Run the following command to view any issues with our `.yaml` files:

```shell
yamllint .
```

Our rules configuration is in the `.yamllint.yaml` file. If you run `yamllint` from a folder that doesn't have the configuration in it (or a link to it), you can specify to use our config file by executing `yamllint -c ../path/to/.yamllint.yaml`.

## Analysis

VS Code will display hints inline when the dart analyzer detects an issue with the code. You can manually run the analyzer to view all of the issues at once with the command:

```shell
flutter analyze .
```

You can then fix the issues manually, or in most cases, use a built-in quick fix to correct the issue. Use the following command to see the issues that can be fixed automatically:

```shell
dart fix --dry-run .
```

And then run this command to apply those fixes if they look ok to you:

```shell
dart fix --apply .
```


## Notes

Please send me suggestions/bug fixes.

# [![gizmosdev-logo]][gizmos.dev] gizmos.dev

<!-- Link references -->

[pub.dev]: https://pub.dev/packages/flutter_prime
[license]: https://github.com/GizmosDev/flutter_prime/blob/main/LICENSE
[repo]: https://github.com/GizmosDev/flutter_prime
[badge-repo]: https://img.shields.io/badge/GitHub-flutter_prime-blue.svg?style=flat
[badge-pubdev]: https://img.shields.io/pub/v/flutter_prime.svg?label=flutter_prime
[github-stars]: https://img.shields.io/github/stars/gizmosdev/flutter_prime?style=social

[gizmos.dev]: https://gizmos.dev/
[gizmosdev-logo]: https://gizmos.dev/images/GizmosDevLogo_32@2x.png

[dart.dev]: https://dart.dev
[flutter.dev]: https://flutter.dev
[cerebral-gardens]: https://www.cerebralgardens.com/
[cerebral-gardens-apps]: https://www.cerebralgardens.com/apps/

[github-davewoodcom]: https://github.com/DaveWoodCom
[mastodon-davewoodx]: https://mastodon.social/@davewoodx
[twitter-davewoodx]: https://twitter.com/davewoodx
[patreon-davewoodx]: https://www.patreon.com/DaveWoodX

[github-gizmosdev]: https://github.com/GizmosDev
[twitter-gizmosdev]: https://twitter.com/gizmosdev

[badge-language]: https://img.shields.io/badge/Dart-%E2%89%A53.14.0-orange.svg?style=flat
[badge-flutter]: https://img.shields.io/badge/Flutter-%E2%89%A53.50.0-02569B.svg?style=flat
[badge-platforms]: https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Linux%20%7C%20macOS%20%7C%20Windows%20%7C%20Web-lightgray.svg?style=flat
[badge-license]: https://img.shields.io/badge/License-BSD%203--Clause-blue.svg?style=flat

[badge-githubsponsors]: https://img.shields.io/badge/GitHub-DaveWoodCom-blue.svg?style=flat
[badge-sponsors]: https://img.shields.io/badge/Sponsors-Cerebral%20Gardens-orange.svg?style=flat
[badge-mastodon]: https://img.shields.io/mastodon/follow/000415670?domain=https%3A%2F%2Fmastodon.social&style=social
[badge-twitter]: https://img.shields.io/twitter/follow/DaveWoodX.svg?style=social
[badge-twitter-gizmosdev]: https://img.shields.io/twitter/follow/GizmosDev.svg?style=social
[badge-patreon]: https://img.shields.io/badge/Patreon-DaveWoodX-F96854.svg?style=flat
