# Sushi Man

A Flutter sushi-ordering app prototype with a menu, search and category filters,
favorites, quantity-aware cart, demo checkout, and local order-status preview.
The interface uses `shadcn_flutter` alongside Flutter Material widgets.

## Requirements

- Flutter 3.47.0 or newer
- Dart 3.13.0 or newer

## Run

```sh
cd uiapp
flutter pub get
flutter run
```

## Prototype behavior

Checkout creates an order in local app state. It does not collect card details,
process a payment, connect to a delivery service, or provide live tracking.
