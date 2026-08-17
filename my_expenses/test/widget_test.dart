import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:my_expenses/main.dart';

void main() {
  setUpAll(() => initializeDateFormatting('en_IN'));

  testWidgets('shows the login screen on launch', (WidgetTester tester) async {
    await tester.pumpWidget(const MyExpensesApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('My Expenses'), findsOneWidget);
  });

  testWidgets('logging in reaches the home dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyExpensesApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Total balance'), findsOneWidget);

    await tester.dragUntilVisible(
      find.text('Recent transactions'),
      find.byType(Scrollable).first,
      const Offset(0, -200),
    );
    expect(find.text('Recent transactions'), findsOneWidget);
  });
}
