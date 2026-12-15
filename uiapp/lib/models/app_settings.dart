import 'package:flutter/foundation.dart';

class AppSettings extends ChangeNotifier {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  String _recipientName = '';
  String _phoneNumber = '';
  String _deliveryAddress = '';

  bool get isDarkMode => _isDarkMode;
  bool get notificationsEnabled => _notificationsEnabled;
  String get recipientName => _recipientName;
  String get phoneNumber => _phoneNumber;
  String get deliveryAddress => _deliveryAddress;

  void setDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    notifyListeners();
  }

  void setNotificationsEnabled(bool value) {
    if (_notificationsEnabled == value) return;
    _notificationsEnabled = value;
    notifyListeners();
  }

  void saveDeliveryDetails({
    required String recipientName,
    required String phoneNumber,
    required String deliveryAddress,
  }) {
    _recipientName = recipientName.trim();
    _phoneNumber = phoneNumber.trim();
    _deliveryAddress = deliveryAddress.trim();
    notifyListeners();
  }
}
