
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:gacs/main.dart';

void main() {
  testWidgets('GACS 3.5 inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const GACSApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
