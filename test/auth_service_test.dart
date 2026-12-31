import 'package:flutter_test/flutter_test.dart';
import 'package:paysafe/services/auth_service.dart';

void main() {
  group('AuthService', () {
    late AuthService auth;

    setUp(() {
      auth = AuthService();
    });

    test('demo user signs in with valid password', () {
      final res = auth.login(email: 'suruthika@paysafe.app', password: 'PaySafe@123');
      expect(res.success, isTrue);
      expect(res.user?.upiId, 'suruthika@paysafe');
    });

    test('register creates new user and blocks duplicates', () {
      final ok = auth.register(
        name: 'Test User',
        email: 'test@example.com',
        phone: '9876543211',
        upiId: 'test@okaxis',
        password: 'Strong@Password1',
      );
      expect(ok.success, isTrue);

      final dup = auth.register(
        name: 'Test User',
        email: 'TEST@example.com',
        phone: '9876543211',
        upiId: 'test@okaxis',
        password: 'Strong@Password1',
      );
      expect(dup.success, isFalse);
    });

    test('locks account after 5 consecutive failed logins', () {
      for (var i = 0; i < 4; i++) {
        final res = auth.login(email: 'suruthika@paysafe.app', password: 'WrongPassword1!');
        expect(res.success, isFalse);
      }
      final fifth = auth.login(email: 'suruthika@paysafe.app', password: 'WrongPassword1!');
      expect(fifth.success, isFalse);
      expect(fifth.message.toLowerCase(), contains('locked'));

      final blocked = auth.login(email: 'suruthika@paysafe.app', password: 'PaySafe@123');
      expect(blocked.success, isFalse);
    });
  });
}
