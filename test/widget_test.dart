import 'package:flutter_test/flutter_test.dart';

import 'package:raiz_mixteca/main.dart';

void main() {
  testWidgets('La aplicación RaízMixteca inicia correctamente', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RaizMixtecaApp());

    expect(find.text('RaízMixteca'), findsOneWidget);

    expect(find.text('Del origen a tus manos'), findsNWidgets(2));

    expect(
      find.text('Buscar productos de la Mixteca...'),
      findsOneWidget,
    );
  });
}
