import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/checkout_validation.dart';

void main() {
  test('validates required recipient name', () {
    expect(CheckoutValidation.recipientName(null), isNotNull);
    expect(CheckoutValidation.recipientName(' A '), isNotNull);
    expect(CheckoutValidation.recipientName('Amina'), isNull);
  });

  test('validates phone number digit count while allowing formatting', () {
    expect(CheckoutValidation.phoneNumber('12345'), isNotNull);
    expect(CheckoutValidation.phoneNumber('+92 (300) 123-4567'), isNull);
    expect(CheckoutValidation.phoneNumber('letters1234567890'), isNotNull);
    expect(CheckoutValidation.phoneNumber('12345678901234'), isNotNull);
  });

  test('requires a complete delivery address', () {
    expect(CheckoutValidation.deliveryAddress('Main St'), isNotNull);
    expect(CheckoutValidation.deliveryAddress('--------'), isNotNull);
    expect(
      CheckoutValidation.deliveryAddress('12 Main Street, Karachi'),
      isNull,
    );
    expect(
      CheckoutValidation.deliveryAddress('شارع النور، ١٢'),
      isNull,
    );
  });
}
