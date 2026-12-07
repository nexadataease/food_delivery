class Validators {
  Validators._();

  static String? fullName(String? v) {
    final value = (v ?? '').trim();
    if (value.isEmpty) return 'Full name is required';
    if (value.split(RegExp(r'\s+')).length < 2) {
      return 'Enter your first and last name';
    }
    return null;
  }

  static String? email(String? v) {
    final value = (v ?? '').trim();
    if (value.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$').hasMatch(value);
    return ok ? null : 'Enter a valid email address';
  }

  /// Accepts 08012345678, 8012345678, +2348012345678 or 2348012345678.
  static String? phone(String? v) {
    if ((v ?? '').trim().isEmpty) return 'Phone number is required';
    return normalizeNgPhone(v!) == null
        ? 'Enter a valid Nigerian phone number'
        : null;
  }

  /// Returns +234XXXXXXXXXX, or null if the number isn't a valid NG mobile.
  static String? normalizeNgPhone(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), '');
    String national;
    if (digits.startsWith('234') && digits.length == 13) {
      national = digits.substring(3);
    } else if (digits.startsWith('0') && digits.length == 11) {
      national = digits.substring(1);
    } else if (digits.length == 10) {
      national = digits;
    } else {
      return null;
    }
    return RegExp(r'^[789][01]\d{8}$').hasMatch(national)
        ? '+234$national'
        : null;
  }

  static String? loginPassword(String? v) =>
      (v == null || v.isEmpty) ? 'Password is required' : null;

  static String? newPassword(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Use at least 8 characters';
    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'\d').hasMatch(value)) {
      return 'Include at least one letter and one number';
    }
    return null;
  }
}