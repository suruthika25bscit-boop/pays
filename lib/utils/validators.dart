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
