import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_prime/flutter_prime.dart';
import 'package:flutter_prime_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

String seedHex(WidgetTester tester) => tester.widget<Text>(find.byKey(const Key('seedHex'))).data!;

Future<void> tapButton(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Starts in the Material look on Android and shows the seed colour', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(CupertinoPageScaffold), findsNothing);
    expect(seedHex(tester), 'Seed colour: #3366cc');
    expect(find.text('#3366cc'), findsOneWidget); // the seed swatch
    expect(find.byType(EmptyIcon), findsOneWidget);
    expect(find.byType(EmptyView), findsOneWidget);
  });

  testWidgets('Random colour changes the seed and Reset colour restores it', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    await tapButton(tester, 'Random colour');
    expect(seedHex(tester), isNot('Seed colour: #3366cc'));

    await tapButton(tester, 'Reset colour');
    expect(seedHex(tester), 'Seed colour: #3366cc');
  });

  testWidgets('Toggle brightness switches between light and dark', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    expect(find.textContaining('Brightness: light'), findsOneWidget);

    await tapButton(tester, 'Toggle brightness');
    expect(find.textContaining('Brightness: dark'), findsOneWidget);
  });

  testWidgets('Switches between the Material and Cupertino looks', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tapButton(tester, 'Random colour');
    final seed = seedHex(tester);

    await tapButton(tester, 'Switch to Cupertino');
    expect(find.byType(CupertinoPageScaffold), findsOneWidget);
    expect(find.byType(Scaffold), findsNothing);
    expect(seedHex(tester), seed);

    await tapButton(tester, 'Switch to Material');
    expect(find.byType(Scaffold), findsOneWidget);
    expect(seedHex(tester), seed);
  });

  testWidgets('Show details replaces the EmptyView', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    const details = 'These details are shown in place of an EmptyView.';
    expect(find.text(details), findsNothing);

    await tapButton(tester, 'Show details');
    expect(find.text(details), findsOneWidget);

    await tapButton(tester, 'Hide details');
    expect(find.text(details), findsNothing);
  });

  testWidgets('Starts in the Cupertino look on iOS', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await tester.pumpWidget(const ExampleApp());

    expect(find.byType(CupertinoPageScaffold), findsOneWidget);
    expect(find.byType(Scaffold), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('The Cupertino look has a plain button and a colour picker', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tapButton(tester, 'Switch to Cupertino');
    expect(find.byType(CupertinoPicker), findsOneWidget);

    await tapButton(tester, 'Plain button: random colour');
    expect(seedHex(tester), isNot('Seed colour: #3366cc'));

    // The plain button uses Cupertino's 17 pt action text, not a display-size style.
    final style = DefaultTextStyle.of(tester.element(find.text('Plain button: random colour'))).style;
    expect(style.fontSize, 17);
  });

  testWidgets('The Cupertino picker follows seed changes made elsewhere', (tester) async {
    int pickerRow() => tester.widget<CupertinoPicker>(find.byKey(const Key('colorPicker'))).scrollController!.selectedItem;
    Future<void> scrollPickerOneRow() async {
      await tester.ensureVisible(find.byKey(const Key('colorPicker')));
      await tester.drag(find.byKey(const Key('colorPicker')), const Offset(0, -50));
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const ExampleApp());
    await tapButton(tester, 'Switch to Cupertino');
    expect(pickerRow(), 1); // Blue, the default seed

    await scrollPickerOneRow();
    expect(pickerRow(), 2);
    expect(seedHex(tester), 'Seed colour: #339966'); // Green

    // A random seed isn't a preset, so the picker moves to Custom.
    await tapButton(tester, 'Plain button: random colour');
    expect(pickerRow(), 0);

    // Green can be picked again straight away (Custom, then Blue, then Green).
    await scrollPickerOneRow();
    await scrollPickerOneRow();
    expect(seedHex(tester), 'Seed colour: #339966');

    // Reset colour moves the picker back to Blue.
    await tapButton(tester, 'Reset colour');
    expect(pickerRow(), 1);
  });
}
