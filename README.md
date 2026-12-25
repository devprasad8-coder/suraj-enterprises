# Suraj Enterprises — Flutter starter

This is a local-first Android shopping app prototype with sample products in:
- Groceries
- Packaged snacks
- Beauty products
- Stationery

Prototype features: browse/filter products, search, add/remove cart items, checkout form, home delivery/shop pickup selector, COD/UPI selection.

## Important
This is a starter prototype, not a production-ready Play Store app. The checkout currently displays a confirmation locally and does **not** send orders or collect payments. Before publishing, connect a secure backend/admin catalog, real order notifications, verified payment integration (if needed), privacy policy, app signing, and Play Store listing/compliance.

## Run
Install Flutter SDK, then in this folder:
```bash
flutter pub get
flutter run
```
To build an Android release:
```bash
flutter build appbundle
```
