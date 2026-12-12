//
//  flutter_prime_example
//
//  Copyright (c) 2022-2026, Dave Wood, Cerebral Gardens.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_prime/flutter_prime.dart';

void main() {
  runApp(const ExampleApp());
}

/// A tour of flutter_prime that runs in either the Material or the Cupertino look.
class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  static const title = 'flutter_prime';
  static final defaultSeed = ColorPrime.fromHex('#3366cc');

  // Start in the Cupertino look on Apple platforms and Material elsewhere; the in-app button switches between them.
  // defaultTargetPlatform, unlike dart:io's Platform, also works on the web.
  bool _useMaterial = switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => false,
    _ => true,
  };

  // Start with the platform's light or dark setting.
  Brightness _brightness = BrightnessPrime.platformBrightness;

  Color _seed = defaultSeed;
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(colorSchemeSeed: _seed, brightness: _brightness);

    final showcase = Showcase(
      useMaterial: _useMaterial,
      brightness: _brightness,
      seed: _seed,
      showDetails: _showDetails,
      onRandomColor: () => setState(() => _seed = ColorPrime.random()),
      onResetColor: () => setState(() => _seed = defaultSeed),
      onPickColor: (color) => setState(() => _seed = color),
      onToggleBrightness: () => setState(() => _brightness = _brightness == Brightness.light ? Brightness.dark : Brightness.light),
      onToggleLook: () => setState(() => _useMaterial = !_useMaterial),
      onToggleDetails: () => setState(() => _showDetails = !_showDetails),
    );

    if (_useMaterial) {
      return MaterialApp(
        title: title,
        theme: theme,
        home: Scaffold(
          appBar: AppBar(title: const Text(title)),
          body: SafeArea(child: showcase),
        ),
      );
    }

    // ThemeDataPrime.cupertinoThemeData gives the Cupertino look the same colours as the Material theme.
    return CupertinoApp(
      title: title,
      theme: theme.cupertinoThemeData,
      home: CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text(title)),
        child: SafeArea(child: showcase),
      ),
    );
  }
}

/// The example's single screen: one section per flutter_prime extension or widget.
class Showcase extends StatelessWidget {
  const Showcase({
    super.key,
    required this.useMaterial,
    required this.brightness,
    required this.seed,
    required this.showDetails,
    required this.onRandomColor,
    required this.onResetColor,
    required this.onPickColor,
    required this.onToggleBrightness,
    required this.onToggleLook,
    required this.onToggleDetails,
  });

  final bool useMaterial;
  final Brightness brightness;
  final Color seed;
  final bool showDetails;
  final VoidCallback onRandomColor;
  final VoidCallback onResetColor;
  final ValueChanged<Color> onPickColor;
  final VoidCallback onToggleBrightness;
  final VoidCallback onToggleLook;
  final VoidCallback onToggleDetails;

  Widget _button(String label, VoidCallback onPressed) {
    return useMaterial ? FilledButton(onPressed: onPressed, child: Text(label)) : CupertinoButton.filled(onPressed: onPressed, child: Text(label));
  }

  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  Widget _swatch(String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(height: 48, color: color),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
          Text(color.toHex(includeAlpha: false), style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heading('ColorPrime'),
          Text('Seed colour: ${seed.toHex(includeAlpha: false)}', key: const Key('seedHex')),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _button('Random colour', onRandomColor),
              _button('Reset colour', onResetColor),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 4,
            children: [
              _swatch('darken 40%', seed.darken(percent: 40)),
              _swatch('darken 20%', seed.darken(percent: 20)),
              _swatch('seed', seed),
              _swatch('lighten 20%', seed.lighten(percent: 20)),
              _swatch('lighten 40%', seed.lighten(percent: 40)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Lighten the tint in dark mode so the icon stands out against the dark background.
              ColorFiltered(
                colorFilter: (brightness == Brightness.dark ? seed.lighten(percent: 40) : seed).filter(),
                child: const Icon(Icons.star, size: 48),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  brightness == Brightness.dark ? 'An icon tinted with seed.lighten(percent: 40).filter()' : 'An icon tinted with seed.filter()',
                ),
              ),
            ],
          ),

          _heading('BrightnessPrime'),
          Text('Brightness: ${brightness.name}, matches the platform: ${brightness.isPlatformBrightness ? 'yes' : 'no'}'),
          const SizedBox(height: 8),
          _button('Toggle brightness', onToggleBrightness),

          _heading('ThemeDataPrime'),
          Text(
            useMaterial ? 'Showing the Material look.' : 'Showing the Cupertino look, themed with ThemeData.cupertinoThemeData.',
          ),
          const SizedBox(height: 8),
          _button(useMaterial ? 'Switch to Cupertino' : 'Switch to Material', onToggleLook),
          if (!useMaterial) ...[
            const SizedBox(height: 8),
            CupertinoButton(onPressed: onRandomColor, child: const Text('Plain button: random colour')),
            SeedPicker(seed: seed, onPickColor: onPickColor),
          ],

          _heading('EmptyIcon'),
          const Row(spacing: 8, children: [Icon(Icons.undo), Icon(Icons.redo), EmptyIcon(), Icon(Icons.delete)]),
          const SizedBox(height: 4),
          const Text('The gap before the delete icon is an EmptyIcon.'),

          _heading('EmptyView'),
          _button(showDetails ? 'Hide details' : 'Show details', onToggleDetails),
          const SizedBox(height: 8),
          showDetails ? const Text('These details are shown in place of an EmptyView.') : const EmptyView(),
        ],
      ),
    );
  }
}

/// A Cupertino picker of preset seed colours, which shows the picker text style from cupertinoThemeData.
///
/// The first row, "Custom", is selected whenever the seed isn't one of the presets, e.g. after Random colour.
class SeedPicker extends StatefulWidget {
  const SeedPicker({super.key, required this.seed, required this.onPickColor});

  final Color seed;
  final ValueChanged<Color> onPickColor;

  static final presets = {
    'Blue': ColorPrime.fromHex('#3366cc'),
    'Green': ColorPrime.fromHex('#339966'),
    'Red': ColorPrime.fromHex('#cc3366'),
    'Orange': ColorPrime.fromHex('#cc7733'),
  };

  /// The picker row for [seed]: its preset's row, or 0 ("Custom").
  static int rowFor(Color seed) => presets.values.toList().indexOf(seed) + 1;

  @override
  State<SeedPicker> createState() => _SeedPickerState();
}

class _SeedPickerState extends State<SeedPicker> {
  late final _controller = FixedExtentScrollController(initialItem: SeedPicker.rowFor(widget.seed));

  @override
  void didUpdateWidget(SeedPicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Follow seed changes made elsewhere. When the change came from this picker the row already matches.
    final row = SeedPicker.rowFor(widget.seed);
    if (widget.seed != oldWidget.seed && row != _controller.selectedItem) {
      // Jump after this frame: jumping notifies onSelectedItemChanged, which mustn't run during a build.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _controller.hasClients) _controller.jumpToItem(row);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: CupertinoPicker(
        key: const Key('colorPicker'),
        scrollController: _controller,
        itemExtent: 32,
        onSelectedItemChanged: (row) {
          // Row 0 ("Custom") keeps the current seed.
          if (row > 0) widget.onPickColor(SeedPicker.presets.values.elementAt(row - 1));
        },
        children: [
          const Center(child: Text('Custom')),
          for (final name in SeedPicker.presets.keys) Center(child: Text(name)),
        ],
      ),
    );
  }
}
