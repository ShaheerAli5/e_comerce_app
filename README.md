# StyleCart — E-Commerce App Prototype

A Flutter shopping application demonstrating the journey from product discovery to cart, checkout and order history.

## Features

- Product browsing and product-detail views backed by bundled sample data
- Cart operations with item quantities and removal
- Checkout and payment-screen flows
- Order history and status screens
- Sign-in, sign-up and password recovery interfaces

## Technology stack

Flutter · Dart

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.10.1`).
- A supported device/emulator and the required platform development tools.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/e_comerce_app.git
cd e_comerce_app
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/screens/`](lib/screens/)
- [`lib/models/`](lib/models/)
- [`lib/services/cart_service.dart`](lib/services/cart_service.dart)
- [`lib/services/order_service.dart`](lib/services/order_service.dart)
- [`lib/data/dummy_data.dart`](lib/data/dummy_data.dart)

## Project status

A demonstration storefront using sample data. Payment and account screens are UI workflows; a real payment gateway or live storefront is not established by this repository.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
