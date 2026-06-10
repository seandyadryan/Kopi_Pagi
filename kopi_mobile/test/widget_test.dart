import 'package:flutter_test/flutter_test.dart';

import 'package:kopi_mobile/main.dart';

void main() {
  testWidgets('Kopi Pagi onboarding renders', (WidgetTester tester) async {
    await tester.pumpWidget(const KopiPagiApp());

    expect(find.text('Pengalaman Terbaik Menikmati Kopi'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
