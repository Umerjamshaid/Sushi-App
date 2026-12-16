class CheckoutValidation {
  static String? recipientName(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'Enter the recipient’s name.';
    }
    return null;
  }

  static String? phoneNumber(String? value) {
    final phone = value?.trim() ?? '';
    if (!RegExp(r'^\+?[\d\s().-]+$').hasMatch(phone)) {
      return 'Enter a valid phone number.';
    }
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 13) {
      return 'Enter a valid phone number.';
    }
    return null;
  }

  static String? deliveryAddress(String? value) {
    final address = value?.trim() ?? '';
    if (address.length < 8 ||
        !RegExp(r'\p{L}', unicode: true).hasMatch(address)) {
      return 'Enter a complete delivery address.';
    }
    return null;
  }
}
