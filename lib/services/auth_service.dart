import 'dart:convert';
import 'dart:math';

class AuthUser {
  final String name;
  final String email;
  final String phone;
  final String upiId;
  final String salt;
  final String passwordHash;
  final DateTime createdAt;

  const AuthUser({
    required this.name,
    required this.email,
    required this.phone,
    required this.upiId,
    required this.salt,
    required this.passwordHash,
    required this.createdAt,
  });

  AuthUser copyWith({String? salt, String? passwordHash}) => AuthUser(
        name: name,
        email: email,
        phone: phone,
        upiId: upiId,
        salt: salt ?? this.salt,
        passwordHash: passwordHash ?? this.passwordHash,
        createdAt: createdAt,
      );

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isEmpty ? 'U' : name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}

class AuthResult {
  final bool success;
  final String message;
  final AuthUser? user;

  const AuthResult({required this.success, required this.message, this.user});
}

class Validators {
  static final _emailRegex = RegExp(r'^[\w.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
  static final _phoneRegex = RegExp(r'^[6-9]\d{9}$');
  static final _upiRegex = RegExp(r'^[\w.\-]{2,256}@[a-zA-Z]{2,64}$');

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Full name is required';
    if (v.length < 3) return 'Enter at least 3 characters';
    if (!RegExp(r"^[a-zA-Z\s.'-]+$").hasMatch(v)) return 'Name contains invalid characters';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!_emailRegex.hasMatch(v)) return 'Enter a valid email address';
    return null;
  }

  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Mobile number is required';
    if (!_phoneRegex.hasMatch(v)) return 'Enter a valid 10-digit Indian mobile number';
    return null;
  }

  static String? upiId(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'UPI ID is required';
    if (!_upiRegex.hasMatch(v)) return 'Format: name@bank (e.g. user@paysafe)';
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? strongPassword(String? value) {
    final v = value ?? '';
    if (v.length < 8) return 'Use at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(v)) return 'Add an uppercase letter (A-Z)';
    if (!RegExp(r'[a-z]').hasMatch(v)) return 'Add a lowercase letter (a-z)';
    if (!RegExp(r'\d').hasMatch(v)) return 'Add at least one number (0-9)';
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(v)) return 'Add a special symbol (!@#\$...)';
    return null;
  }

  static int passwordStrength(String value) {
    if (value.isEmpty) return 0;
    int score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value) && RegExp(r'[a-z]').hasMatch(value)) score++;
    if (RegExp(r'\d').hasMatch(value)) score++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(value)) score++;
    return score;
  }
}

class AuthService {
  final Map<String, AuthUser> _users = {};
  int _failedAttempts = 0;
  DateTime? _lockedUntil;
  static const int maxAttempts = 5;
  static const Duration lockoutDuration = Duration(seconds: 30);

  AuthService() {
    final salt = _generateSalt();
    _users['suruthika@paysafe.app'] = AuthUser(
      name: 'Suruthika R',
      email: 'suruthika@paysafe.app',
      phone: '9876543210',
      upiId: 'suruthika@paysafe',
      salt: salt,
      passwordHash: _hashPassword('PaySafe@123', salt),
      createdAt: DateTime.now(),
    );
  }

  AuthUser get demoUser => _users['suruthika@paysafe.app']!;

  int get remainingAttempts => (maxAttempts - _failedAttempts).clamp(0, maxAttempts);

  Duration get remainingLockout {
    if (_lockedUntil == null) return Duration.zero;
    final diff = _lockedUntil!.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  AuthResult register({
    required String name,
    required String email,
    required String phone,
    required String upiId,
    required String password,
  }) {
    final key = email.trim().toLowerCase();
    if (_users.containsKey(key)) {
      return const AuthResult(success: false, message: 'An account with this email already exists.');
    }
    final salt = _generateSalt();
    final user = AuthUser(
      name: name.trim(),
      email: key,
      phone: phone.trim(),
      upiId: upiId.trim().toLowerCase(),
      salt: salt,
      passwordHash: _hashPassword(password, salt),
      createdAt: DateTime.now(),
    );
    _users[key] = user;
    return AuthResult(success: true, message: 'Account created securely.', user: user);
  }

  AuthResult login({required String email, required String password}) {
    final lock = remainingLockout;
    if (lock > Duration.zero) {
      return AuthResult(
        success: false,
        message: 'Too many attempts. Try again in ${lock.inSeconds + 1}s.',
      );
    }

    final key = email.trim().toLowerCase();
    final user = _users[key];
    if (user == null || !_constantTimeEquals(_hashPassword(password, user.salt), user.passwordHash)) {
      _failedAttempts++;
      if (_failedAttempts >= maxAttempts) {
        _lockedUntil = DateTime.now().add(lockoutDuration);
        _failedAttempts = 0;
        return const AuthResult(
          success: false,
          message: 'Account temporarily locked for 30s due to repeated failed attempts.',
        );
      }
      return AuthResult(
        success: false,
        message: 'Invalid email or password ($remainingAttempts attempts left).',
      );
    }

    _failedAttempts = 0;
    _lockedUntil = null;
    return AuthResult(success: true, message: 'Signed in successfully.', user: user);
  }

  AuthResult requestPasswordReset(String email) {
    final key = email.trim().toLowerCase();
    if (!_users.containsKey(key)) {
      return const AuthResult(
        success: true,
        message: 'If this email is registered, a reset link has been sent.',
      );
    }
    return const AuthResult(
      success: true,
      message: 'Password reset instructions sent to your email.',
    );
  }

  String _generateSalt() {
    final rand = Random.secure();
    final bytes = List<int>.generate(16, (_) => rand.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPassword(String password, String salt) {
    var data = utf8.encode('$salt:$password:paysafe_v1');
    for (var i = 0; i < 64; i++) {
      data = _sha256(data);
    }
    return base64Encode(data);
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  // Standard FIPS 180-4 SHA-256 (zero external package dependencies)
  static const List<int> _k = [
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
  ];

  static int _rotr(int x, int n) => ((x & 0xffffffff) >> n) | ((x << (32 - n)) & 0xffffffff);

  static List<int> _sha256(List<int> input) {
    final msg = List<int>.from(input);
    final bitLen = input.length * 8;
    msg.add(0x80);
    while ((msg.length % 64) != 56) {
      msg.add(0);
    }
    for (var i = 7; i >= 0; i--) {
      msg.add((bitLen >> (i * 8)) & 0xff);
    }

    var h0 = 0x6a09e667, h1 = 0xbb67ae85, h2 = 0x3c6ef372, h3 = 0xa54ff53a;
    var h4 = 0x510e527f, h5 = 0x9b05688c, h6 = 0x1f83d9ab, h7 = 0x5be0cd19;
    final w = List<int>.filled(64, 0);

    for (var i = 0; i < msg.length; i += 64) {
      for (var t = 0; t < 16; t++) {
        w[t] = (msg[i + t * 4] << 24) |
            (msg[i + t * 4 + 1] << 16) |
            (msg[i + t * 4 + 2] << 8) |
            msg[i + t * 4 + 3];
      }
      for (var t = 16; t < 64; t++) {
        final s0 = _rotr(w[t - 15], 7) ^ _rotr(w[t - 15], 18) ^ ((w[t - 15] & 0xffffffff) >> 3);
        final s1 = _rotr(w[t - 2], 17) ^ _rotr(w[t - 2], 19) ^ ((w[t - 2] & 0xffffffff) >> 10);
        w[t] = (w[t - 16] + s0 + w[t - 7] + s1) & 0xffffffff;
      }

      var a = h0, b = h1, c = h2, d = h3, e = h4, f = h5, g = h6, h = h7;
      for (var t = 0; t < 64; t++) {
        final s1 = _rotr(e, 6) ^ _rotr(e, 11) ^ _rotr(e, 25);
        final ch = (e & f) ^ ((~e) & g);
        final temp1 = (h + s1 + ch + _k[t] + w[t]) & 0xffffffff;
        final s0 = _rotr(a, 2) ^ _rotr(a, 13) ^ _rotr(a, 22);
        final maj = (a & b) ^ (a & c) ^ (b & c);
        final temp2 = (s0 + maj) & 0xffffffff;

        h = g;
        g = f;
        f = e;
        e = (d + temp1) & 0xffffffff;
        d = c;
        c = b;
        b = a;
        a = (temp1 + temp2) & 0xffffffff;
      }

      h0 = (h0 + a) & 0xffffffff;
      h1 = (h1 + b) & 0xffffffff;
      h2 = (h2 + c) & 0xffffffff;
      h3 = (h3 + d) & 0xffffffff;
      h4 = (h4 + e) & 0xffffffff;
      h5 = (h5 + f) & 0xffffffff;
      h6 = (h6 + g) & 0xffffffff;
      h7 = (h7 + h) & 0xffffffff;
    }

    final out = <int>[];
    for (final v in [h0, h1, h2, h3, h4, h5, h6, h7]) {
      out.addAll([(v >> 24) & 0xff, (v >> 16) & 0xff, (v >> 8) & 0xff, v & 0xff]);
    }
    return out;
  }
}
