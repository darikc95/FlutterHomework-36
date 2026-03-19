import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hw_36/features/lessons/presentation/widgets/metric_chip.dart';

void main() {
  testWidgets('MetricChip renders label and value', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MetricChip(
            label: 'Favorites in Drift',
            value: '3',
            color: Colors.orange,
          ),
        ),
      ),
    );

    expect(find.text('Favorites in Drift'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });
}
