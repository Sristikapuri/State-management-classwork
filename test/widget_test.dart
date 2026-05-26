import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_management_classwork/main.dart';

void main() {
  testWidgets('Menu shows coffee items', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: HimalayanBrewApp()));

    expect(find.text('Everest Espresso'), findsOneWidget);
    expect(find.text('Annapurna Latte'), findsOneWidget);
    expect(find.text('Place order'), findsOneWidget);
  });
}
