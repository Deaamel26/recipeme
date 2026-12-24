import 'package:flutter_test/flutter_test.dart';
import 'package:recipeme/main.dart';

void main() {
  testWidgets('aplikasi membuka halaman login', (tester) async {
    await tester.pumpWidget(const ResepApp());
    expect(find.text('Masuk'), findsOneWidget);
  });
}
