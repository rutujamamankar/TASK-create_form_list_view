import 'package:flutter_test/flutter_test.dart';

import 'package:finora_bank/main.dart';

void main() {
  testWidgets(
    'BankVault app loads correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const BankVaultApp(),
      );

      expect(
        find.text('BankVault'),
        findsOneWidget,
      );

      expect(
        find.text('Add Bank Account'),
        findsOneWidget,
      );

      expect(
        find.text('Personal Information'),
        findsOneWidget,
      );

      expect(
        find.text('Bank Information'),
        findsOneWidget,
      );

      expect(
        find.text('Submit & View List'),
        findsOneWidget,
      );
    },
  );
}