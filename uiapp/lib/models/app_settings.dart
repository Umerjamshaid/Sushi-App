import 'package:flutter/foundation.dart';

class AppSettings extends ChangeNotifier {
  bool _isDarkMode = false;
  String _recipientName = '';
  String _phoneNumber = '';
  String _deliveryAddress = '';
  String _deliveryCity = 'Karachi';

  bool get isDarkMode => _isDarkMode;
  String get recipientName => _recipientName;
  String get phoneNumber => _phoneNumber;
  String get deliveryAddress => _deliveryAddress;
  String get deliveryCity => _deliveryCity;

  void setDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    notifyListeners();
  }

  void setDeliveryCity(String value) {
    if (_deliveryCity == value) return;
    _deliveryCity = value;
    notifyListeners();
  }

  void saveDeliveryDetails({
    required String recipientName,
    required String phoneNumber,
    required String deliveryAddress,
    String? deliveryCity,
  }) {
    _recipientName = recipientName.trim();
    _phoneNumber = phoneNumber.trim();
    _deliveryAddress = deliveryAddress.trim();
    if (deliveryCity != null) _deliveryCity = deliveryCity.trim();
    notifyListeners();
  }
}
