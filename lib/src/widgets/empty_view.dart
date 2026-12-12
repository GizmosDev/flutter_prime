library;

import 'package:material_ui/material_ui.dart';

// ignore: unused_import
import 'package:flutter_prime/flutter_prime.dart';

/// A widget with no content that takes up no space.
///
/// A quick way to end a widget tree, or a placeholder during development.
class EmptyView extends StatelessWidget {
  /// Create an empty view.
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
