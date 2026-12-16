# Sushi Orbit

A neighborhood sushi shop demo with a warm rice-paper interface, coral and
wasabi accents, searchable menu, dietary and price filters, favorites, and a
quantity-aware cart. Omakase Orbit builds a deterministic tasting set from
local menu data and the preferences you choose.

DM Sans and DM Serif Display are bundled under the SIL Open Font License, so
the app does not fetch fonts over the network at runtime.

## Requirements

- Flutter 3.47.0 or newer
- Dart version specified in `pubspec.yaml`

## Run

```sh
cd uiapp
flutter pub get
flutter run
```

## Prototype behavior

Checkout validates delivery details and creates an order in local app memory.
The ROLL10 promo, delivery fee, passport progress, and manually advanced order
timeline are demo behavior. Nothing is persisted after the app restarts.

The app does not collect card details, process a payment, connect to a delivery
service, or provide live tracking. Dietary and allergen notes are sample data,
not verified safety guidance.

## Test

```sh
cd uiapp
flutter test
```
