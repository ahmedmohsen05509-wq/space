import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:space/data/celestial_data.dart';
import 'package:space/main.dart';
import 'package:space/widgets/celestial_card.dart';
import 'package:space/widgets/star_field_background.dart';

void main() {
  testWidgets('StarFieldBackground renders child widget', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: StarFieldBackground(
          child: Text('Test Space Child'),
        ),
      ),
    );
    expect(find.text('Test Space Child'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 100));
  });

  testWidgets('CelestialCard displays planet info and handles tap', (WidgetTester tester) async {
    bool tapped = false;
    final earth = CelestialData.bodies.firstWhere((b) => b.name == 'Earth');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CelestialCard(
            body: earth,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Earth'), findsOneWidget);
    expect(find.text('149,598,026 km'), findsOneWidget);

    await tester.tap(find.byType(CelestialCard));
    expect(tapped, isTrue);
  });

  testWidgets('SpaceApp launches and renders Home Screen header', (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('SOLAR SYSTEM'), findsOneWidget);
    expect(find.text('EXPLORE THE'), findsOneWidget);
  });
}
