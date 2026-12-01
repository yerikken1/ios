import 'package:flutter_test/flutter_test.dart';

import 'package:lab12/main.dart';

void main() {
  testWidgets('Login screen has the journal masthead', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Narxoz Journal'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
