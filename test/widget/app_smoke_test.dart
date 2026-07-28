import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:offline_translator/app.dart';

void main() {
  testWidgets('renders the offline translator shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OfflineTranslatorApp()));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Offline Translator'), findsWidgets);
  });
}
