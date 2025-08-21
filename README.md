# Aesthetic Flow Shop

A Flutter e-commerce application built with Clean Architecture principles.

## Features

- **Clean Architecture**: Separation of concerns with domain, data, and presentation layers
- **Multilingual Support**: English and Arabic localization
- **Authentication**: Sign in and sign up functionality
- **Product Browsing**: View products and special offers
- **Shopping Cart**: Add and remove items from cart
- **Dependency Injection**: Using get_it for service locator pattern
- **State Management**: Using Provider for reactive state management

## Project Structure

```
lib/
├── app.dart                  # Main app widget
├── main.dart                 # Entry point
├── core/                     # Core utilities and common functionality
│   ├── di/                   # Dependency injection
│   ├── errors/               # Error handling
│   └── utils/                # Utilities (routes, theme, constants)
├── data/                     # Data layer
│   ├── datasources/          # Data sources (local, remote)
│   ├── models/               # Data models
│   └── repositories_impl/    # Repository implementations
├── domain/                   # Domain layer
│   ├── entities/             # Business entities
│   ├── repositories/         # Repository interfaces
│   └── usecases/             # Use cases
├── l10n/                     # Localization
│   ├── app_ar.arb            # Arabic translations
│   └── app_en.arb            # English translations
└── presentation/            # Presentation layer
    ├── providers/           # State management
    ├── screens/             # UI screens
    └── widgets/             # Reusable widgets
```

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK (3.0.0 or higher)

### Installation

1. Clone the repository
2. Install dependencies:
   ```
   flutter pub get
   ```
3. Run the app:
   ```
   flutter run
   ```

## Architecture

This project follows Clean Architecture principles with three main layers:

1. **Domain Layer**: Contains business logic, entities, repository interfaces, and use cases
2. **Data Layer**: Implements repositories, handles data sources, and contains data models
3. **Presentation Layer**: Contains UI components, state management, and user interaction

## Dependencies

- **provider**: State management
- **get_it**: Dependency injection
- **intl**: Internationalization
- **flutter_localizations**: Localization support

## Assets

- **Images**: Product images and app assets
- **Fonts**: Suwannaphum font for better typography

## Future Improvements

- Add unit and widget tests
- Implement real API integration
- Add user profile management
- Implement checkout process
- Add product search functionality
- Support for dark mode
