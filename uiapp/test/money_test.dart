import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/money.dart';

void main() {
  test('formats integer paisa without floating-point rounding', () {
    expect(formatPaisa(0), 'Rs. 0.00');
    expect(formatPaisa(12345), 'Rs. 123.45');
    expect(formatPaisa(-5), '-Rs. 0.05');
  });
}
