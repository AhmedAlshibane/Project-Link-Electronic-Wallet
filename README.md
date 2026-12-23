# Electronic Wallet Integration

Flutter application project exploring electronic wallet integration alongside a shopping flow.

## Source-backed overview

The application entry point registers authentication, product, cart and wallet Cubits. It defines login, registration, profile, product and product-detail routes, and configures Arabic and English localization.

## Technology

- Flutter / Dart (SDK constraint ^3.10.7)
- flutter_bloc for state management
- easy_localization for Arabic and English
- GetStorage initialization
- Dio, HTTP and SQLite dependencies declared in pubspec.yaml

## Getting started

With a compatible Flutter SDK installed:

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

External service configuration may be required. These commands are suggested setup and verification steps, not a claim of successful execution.

## Status

Portfolio project. The entry point and dependency manifest have been reviewed; live wallet settlement, provider authorization, security and production readiness have not been verified. Do not use real payment credentials or customer data for demonstration.

[Developer portfolio](https://github.com/AhmedAlshibane)
