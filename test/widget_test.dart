import 'package:app_khmer24/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App starts on the splash screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: Khmer24App()));
    expect(find.text('Khmer24'), findsOneWidget);

    // Let the splash timer finish.
    await tester.pump(const Duration(seconds: 2));
  });
}