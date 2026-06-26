import 'package:flutter_test/flutter_test.dart';

import 'package:viltrum/main.dart';

void main() {
  testWidgets('Glass calculator smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const VitrumCoreApp());
    await tester.pumpAndSettle();

    expect(find.text('Vitrum Core'), findsOneWidget);
    expect(find.text('Glass Calculator'), findsOneWidget);
    expect(find.text('Panel (Vidrio)'), findsOneWidget);
    expect(find.text('Marco (Aluminio/PVC)'), findsOneWidget);
    expect(find.text('Panel Specifications'), findsNothing);

    await tester.tap(find.text('Marco (Aluminio/PVC)'));
    await tester.pumpAndSettle();

    expect(find.text('Tipo de Material'), findsOneWidget);
    expect(find.text('Glass Type'), findsNothing);
  });
}
