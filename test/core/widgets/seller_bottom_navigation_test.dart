import 'package:dngo/core/widgets/seller_bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'does not overflow when the device has bottom safe area padding',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(
              padding: EdgeInsets.only(bottom: 34),
              viewPadding: EdgeInsets.only(bottom: 34),
            ),
            child: const Scaffold(
              body: SizedBox.expand(),
              bottomNavigationBar: SellerBottomNavigation(currentIndex: 0),
            ),
          ),
        ),
      );

      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('does not overflow when text scaling is increased', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.4)),
          child: const Scaffold(
            body: SizedBox.expand(),
            bottomNavigationBar: SellerBottomNavigation(currentIndex: 0),
          ),
        ),
      ),
    );

    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'does not overflow when text scaling and bottom safe area are both present',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(
              padding: EdgeInsets.only(bottom: 24),
              viewPadding: EdgeInsets.only(bottom: 24),
              textScaler: TextScaler.linear(1.4),
            ),
            child: const Scaffold(
              body: SizedBox.expand(),
              bottomNavigationBar: SellerBottomNavigation(currentIndex: 0),
            ),
          ),
        ),
      );

      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('does not overflow when labels need extra vertical space', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(2.0),
          ),
          child: const Scaffold(
            body: SizedBox.expand(),
            bottomNavigationBar: SellerBottomNavigation(currentIndex: 0),
          ),
        ),
      ),
    );

    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
