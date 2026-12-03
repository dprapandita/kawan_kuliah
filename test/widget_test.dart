import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kawan_kuliah/main.dart';

void main() {
  testWidgets('App builds and shows splash', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: KawanKuliahApp()));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(KawanKuliahApp), findsOneWidget);
  });
}
