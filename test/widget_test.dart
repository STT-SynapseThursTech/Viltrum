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
    expect(find.text('Tipo de vidrio'), findsOneWidget);
    expect(find.text('Grosor (mm)'), findsNothing);

    await tester.tap(find.text('Vidrio 6 mm'));
    await tester.pumpAndSettle();

    expect(find.text('Marco'), findsWidgets);
    expect(find.text('Vidrio'), findsWidgets);
    expect(find.text('Espejo'), findsOneWidget);

    await tester.tap(find.text('Espejo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('4 mm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Biselado'));
    await tester.pumpAndSettle();

    expect(find.text('Espejo 4 mm Biselado'), findsOneWidget);

    await tester.tap(find.text('Marco (Aluminio/PVC)'));
    await tester.pumpAndSettle();

    expect(find.text('Tipo de Material'), findsOneWidget);
    expect(find.text('Perimetro Total (mm)'), findsNothing);
    expect(find.text('Ancho (cm)'), findsOneWidget);
    expect(find.text('Alto (cm)'), findsOneWidget);
    expect(find.text('Cantidad'), findsOneWidget);

    await tester.tap(find.text('Marco Nacional 4 cm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nacional'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('7 cm'));
    await tester.pumpAndSettle();

    expect(find.text('Marco Nacional 7 cm'), findsOneWidget);
  });
}
