import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:actividad_repositorios/main.dart';

void main() {
  test('La entidad rechaza datos inválidos', () {
    expect(
      () => Vehiculo(modelo: '', placa: 'ABC', anio: 2026),
      throwsAssertionError,
    );
    expect(
      () => Vehiculo(modelo: 'Versa', placa: '', anio: 2026),
      throwsAssertionError,
    );
    expect(
      () => Vehiculo(modelo: 'Versa', placa: 'ABC', anio: 1800),
      throwsAssertionError,
    );
  });

  testWidgets(
    'Registra, valida duplicados y permite deshacer una eliminación',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(900, 1200));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const VehiculosApp());
      await tester.tap(find.text('Registrar vehículo'));
      await tester.pump();
      expect(find.text('Escribe el modelo'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), 'Versa');
      await tester.enterText(find.byType(TextFormField).at(1), 'abc-123');
      await tester.enterText(find.byType(TextFormField).at(2), '2026');
      await tester.tap(find.text('Registrar vehículo'));
      await tester.pumpAndSettle();
      expect(find.text('Placa: ABC-123'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), 'Otro');
      await tester.enterText(find.byType(TextFormField).at(1), 'abc-123');
      await tester.enterText(find.byType(TextFormField).at(2), '2025');
      await tester.tap(find.text('Registrar vehículo'));
      await tester.pump();
      expect(find.text('Esta placa ya está registrada'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byTooltip('Eliminar ABC-123'));
      await tester.tap(find.byTooltip('Eliminar ABC-123'));
      await tester.pumpAndSettle();
      expect(find.text('Placa: ABC-123'), findsNothing);
      await tester.tap(find.text('Deshacer'));
      await tester.pumpAndSettle();
      expect(find.text('Placa: ABC-123'), findsOneWidget);
    },
  );
}
