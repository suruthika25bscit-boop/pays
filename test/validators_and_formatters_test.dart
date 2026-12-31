import 'package:flutter_test/flutter_test.dart';
import 'package:paysafe/utils/formatters.dart';
import 'package:paysafe/utils/validators.dart';

void main() {
  group('Validators', () {
    test('validates names properly', () {
      expect(Validators.name(''), isNotNull);
      expect(Validators.name('Al'), isNotNull);
      expect(Validators.name('Suruthika R'), isNull);
    });

    test('validates emails properly', () {
      expect(Validators.email('bad-email'), isNotNull);
      expect(Validators.email('user@paysafe.app'), isNull);
    });

    test('validates 10-digit Indian mobile numbers', () {
      expect(Validators.phone('1234567890'), isNotNull);
      expect(Validators.phone('98765'), isNotNull);
      expect(Validators.phone('9876543210'), isNull);
    });

    test('validates UPI IDs', () {
      expect(Validators.upiId('invalid-vpa'), isNotNull);
      expect(Validators.upiId('user@okhdfcbank'), isNull);
    });

    test('evaluates strong password rules & strength meter', () {
      expect(Validators.strongPassword('weak'), isNotNull);
      expect(Validators.strongPassword('PaySafe@123'), isNull);
      expect(Validators.passwordStrength('PaySafe@123'), 4);
    });
  });

  group('Formatters', () {
    test('formats currency with commas and rupee symbol', () {
      expect(formatCurrency(48250.5), '₹48,250.50');
      expect(formatCurrency(500), '₹500.00');
    });

    test('formats recent timestamps', () {
      expect(formatShortDate(DateTime.now()), 'Just now');
      expect(formatShortDate(DateTime.now().subtract(const Duration(days: 1))), 'Yesterday');
    });
  });
}
