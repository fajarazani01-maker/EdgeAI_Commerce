# EdgeAI Commerce

A Flutter-based e-commerce application with Edge AI capabilities for intelligent product search, recommendations, and analytics.

## Features

- **Home Screen**: Browse featured products and categories
- **Smart Search**: AI-powered product search functionality
- **Product Catalog**: View and filter products
- **Product Details**: Detailed product information and specifications
- **Dashboard**: Analytics and insights powered by Edge AI
- **Settings**: Customize app preferences and configurations
- **Edge AI Badge**: Visual indicator for AI-enhanced features

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.1)
- Dart SDK (^3.10.1)
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio with Flutter plugins

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd edgeai_commerce
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/                  # Screen widgets
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── products_screen.dart
│   ├── product_detail_screen.dart
│   ├── dashboard_screen.dart
│   └── settings_screen.dart
└── widgets/                  # Reusable widgets
    └── edge_ai_badge.dart
```

## Available Routes

- `/` - Home Screen
- `/search` - Search Screen
- `/products` - Products Catalog
- `/product/:id` - Product Detail (dynamic)
- `/dashboard` - Analytics Dashboard
- `/settings` - Settings

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## Development

### Running Tests

```bash
flutter test
```

### Building for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## Dependencies

- `flutter`: Flutter SDK
- `cupertino_icons`: iOS-style icons

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is private and not published to pub.dev.
