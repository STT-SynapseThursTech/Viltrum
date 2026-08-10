import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:viltrum/main.dart';

void main() {
  testWidgets('Glass calculator smoke test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const VitrumCoreApp());
    await tester.pumpAndSettle();

    expect(find.text('Vitrum Core'), findsOneWidget);
    expect(find.text('Glass Calculator'), findsOneWidget);
    expect(find.text('Panel (Vidrio)'), findsOneWidget);
    expect(find.text('Marco (Aluminio/PVC)'), findsOneWidget);
    expect(find.text('Panel Specifications'), findsNothing);
    expect(find.text('Solo Venta'), findsOneWidget);
    expect(find.text('Instalacion a Domicilio'), findsOneWidget);
    expect(find.text('Tipo de vidrio'), findsOneWidget);
    expect(find.text('Grosor (mm)'), findsNothing);

    await tester.tap(find.text('Vidrio 6 mm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vidrio').last);
    await tester.pumpAndSettle();
    expect(find.text('3 mm'), findsOneWidget);
    expect(find.text('8 mm Bronce'), findsOneWidget);
    expect(find.text('10 mm'), findsNothing);
    await tester.tap(find.text('8 mm Bronce'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), '100');
    await tester.enterText(find.byType(TextField).at(1), '50');
    await tester.enterText(find.byType(TextField).at(2), '1');
    await tester.pumpAndSettle();

    expect(find.text('Vidrio 8 mm Bronce'), findsOneWidget);
    expect(find.text('S/ 18.00 / pie2'), findsOneWidget);
    expect(find.text('S/ 100.00'), findsWidgets);

    await tester.tap(find.text('Vidrio 8 mm Bronce'));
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
    expect(find.text('S/ 111.00'), findsWidgets);

    await tester.ensureVisible(find.text('Instalacion a Domicilio'));
    await tester.tap(find.text('Instalacion a Domicilio'));
    await tester.pumpAndSettle();

    expect(find.text('Direccion de instalacion'), findsOneWidget);
    expect(find.text('Precio final de instalacion'), findsOneWidget);
    expect(find.text('Pendiente de calculo'), findsWidgets);

    await tester.enterText(
      find.byType(TextField).last,
      'Av. Principal 123, Lima',
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Marco (Aluminio/PVC)'));
    await tester.tap(find.text('Marco (Aluminio/PVC)'));
    await tester.pumpAndSettle();

    expect(find.text('Tipo de Material'), findsOneWidget);
    expect(find.text('Perimetro Total (mm)'), findsNothing);
    expect(find.text('Ancho (cm)'), findsOneWidget);
    expect(find.text('Alto (cm)'), findsOneWidget);
    expect(find.text('Cantidad'), findsWidgets);

    await tester.tap(find.text('Marco Nacional 4 cm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nacional'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('7 cm'));
    await tester.pumpAndSettle();

    expect(find.text('Marco Nacional 7 cm'), findsOneWidget);
  });
}
