import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:plantas_app/main.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('Muestra la pantalla principal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Especies de Plantas'), findsOneWidget);
    expect(find.text('Nombre de la especie'), findsOneWidget);
    expect(find.text('Guardar'), findsOneWidget);
    expect(find.text('No hay especies guardadas aún.'), findsOneWidget);
  });

  testWidgets('No permite guardar nombre vacío', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Guardar'));
    await tester.pump();
    expect(find.text('No hay especies guardadas aún.'), findsOneWidget);
  });
}
