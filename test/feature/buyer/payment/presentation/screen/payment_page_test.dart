import 'package:dngo/feature/buyer/payment/presentation/screen/payment_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the final slot when the current time still fits within it', () {
    final slots = getAvailableDeliverySlots(now: DateTime(2026, 4, 23, 17, 49));

    expect(slots, isNotEmpty);
    expect(slots.last['id'], 'KG21');
    expect(slots.any((slot) => slot['time'] == '18:30 - 19:00'), isTrue);
  });

  test('returns no slots after the end-of-day cutoff', () {
    final slots = getAvailableDeliverySlots(now: DateTime(2026, 4, 23, 19, 0));

    expect(slots, isEmpty);
  });
}
