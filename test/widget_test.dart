import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_site/main.dart';

void main() {
  testWidgets('Editorial portfolio loads', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('AC'), findsWidgets);
    expect(find.text('Anish Chaulagain'), findsWidgets);
    expect(find.text('View selected works'), findsOneWidget);
  });
}
