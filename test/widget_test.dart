import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:poetistic_app/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('shows poetry feed and toggles likes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: PoetisticApp()));

    expect(find.text('Morning Archive'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    expect(find.text('Curated daily'), findsOneWidget);
    expect(find.text('Morning Archive'), findsOneWidget);
    expect(find.text('Saved'), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();

    expect(find.text('Saved'), findsOneWidget);
  });
}
