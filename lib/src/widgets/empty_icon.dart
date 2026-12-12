library;

import 'package:material_ui/material_ui.dart';

// ignore: unused_import
import 'package:flutter_prime/flutter_prime.dart';

/// An invisible [Icon] that still takes up an icon's space.
///
/// Useful for spacing out groups of icon buttons.
class EmptyIcon extends Icon {
  /// Create an invisible icon.
  const EmptyIcon({super.key}) : super(Icons.space_bar, color: Colors.transparent);
}
