import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:project21/main.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('renders dashboard shell', (tester) async {
    await tester.pumpWidget(const DashboardApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Top Rating\nProject'), findsOneWidget);
    expect(find.text('All Projects'), findsOneWidget);
  });

  testWidgets('opens mobile drawer without throwing', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DashboardApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Pooja Mishra'), findsOneWidget);
    expect(find.text('Employees'), findsOneWidget);
  });
}
