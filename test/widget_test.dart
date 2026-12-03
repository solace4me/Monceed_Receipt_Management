import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:receipts/app.dart';
import 'package:receipts/core/strings.dart';

void main() {
  testWidgets('Home shows the two main buttons', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MonceedApp()));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.scanReceipt), findsOneWidget);
    expect(find.text(AppStrings.myReceipts), findsOneWidget);
  });

  testWidgets('MY RECEIPTS opens the empty receipt list', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MonceedApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.myReceipts));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.noReceiptsTitle), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
