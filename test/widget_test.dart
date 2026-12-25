import 'package:flutter_test/flutter_test.dart';
import 'package:smartkasir_app/main.dart';

void main() {
  testWidgets('SmartKasir launches with 10-second splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SmartKasirApp());

    // Verifikasi teks splash screen dan timer awal 10 detik
    expect(find.text('SmartKasir'), findsOneWidget);
    expect(
      find.text('Menyiapkan sistem SmartKasir (10 detik)...'),
      findsOneWidget,
    );
  });
}
