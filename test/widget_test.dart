import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_app/main.dart';

void main() {
  testWidgets('Ana ekran açılır', (tester) async {
    await tester.pumpWidget(const MiniCatalogApp());
    expect(find.text('Keşfet'), findsOneWidget);
  });
}
