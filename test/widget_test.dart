import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab14/main.dart';
import 'package:lab14/catalog.dart';
import 'package:lab14/source_link.dart';

void main() {
  test('Ten tasks and exercise-specific source paths', () {
    expect(tasks.length, 10);
    expect(sourceUri('exercise_06.dart').path, endsWith('/lib/exercise_06.dart'));
    expect(sourceUri().scheme, 'https');
  });
  testWidgets('Open first exercise and toggle lights', (tester) async {
    await tester.pumpWidget(const Lab14App());
    expect(find.text('Motion Lab'), findsOneWidget);
    await tester.tap(find.text('Цагдаагийн машины гэрэл'));
    await tester.pumpAndSettle();
    expect(find.text('Гэрэл унтраалттай'), findsOneWidget);
    await tester.ensureVisible(find.text('Асаах'));
    await tester.tap(find.text('Асаах'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Гэрэл асаалттай'), findsOneWidget);
    await tester.ensureVisible(find.text('Унтраах'));
    await tester.tap(find.text('Унтраах'));
    await tester.pumpAndSettle();
    expect(find.text('Гэрэл унтраалттай'), findsOneWidget);
    expect(find.byIcon(Icons.code_rounded), findsWidgets);
  });
  testWidgets('Mobile home fits 360px', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const Lab14App());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
