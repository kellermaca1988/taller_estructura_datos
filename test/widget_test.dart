import 'package:flutter_test/flutter_test.dart';
import 'package:talle_structura_datos/main.dart';

void main() {
  testWidgets('Menu principal muestra las tres estructuras', (tester) async {
    await tester.pumpWidget(const MiApp());
    expect(find.text('Lista'), findsOneWidget);
    expect(find.text('Pila'), findsOneWidget);
    expect(find.text('Cola'), findsOneWidget);
  });
}
