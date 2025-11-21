# Grocery App

A modern Flutter application for grocery shopping with a beautiful UI, smooth animations, and comprehensive features including product browsing, cart management, and favorites.

## Features

- 🛒 **Shopping Cart**: Add, remove, and manage items with quantity controls
- ❤️ **Favorites**: Save your favorite products for quick access
- 🏪 **Product Browsing**: Browse products by categories with image sliders
- 📱 **Product Details**: Detailed product information with expandable sections
- 🎨 **Modern UI**: Clean, intuitive interface with smooth animations
- 🖼️ **Image Optimization**: Efficient image loading and caching
- ⚡ **Performance**: Optimized with state management and caching

## Key Technologies & Libraries

### Image Loading & Caching

**CachedNetworkImage** (`cached_network_image: ^3.3.1`)
- Efficient network image loading with automatic caching
- Reduces bandwidth usage and improves app performance
- Used throughout the app for product images, category icons, and slider images
- Provides placeholder and error widgets for better UX

**Shimmer** (`shimmer: ^3.0.0`)
- Beautiful loading placeholders with shimmer effect
- Used for image loading states to provide visual feedback
- Creates a polished user experience during content loading
- Implemented with `Shimmer.fromColors` for consistent styling

### Animations

The app features smooth, polished animations throughout:

- **AnimatedSwitcher**: Used for transitioning between states (e.g., "Add to Basket" ↔ "Remove from Cart" button)
- **AnimatedCrossFade**: Smooth expand/collapse animations for product details and nutrition sections
- **FadeTransition & SizeTransition**: Combined for elegant button state changes
- **PageView Animations**: Smooth image slider transitions with `smooth_page_indicator`
- **Hero Animations**: Shared element transitions for product images (where applicable)
- **AnimatedContainer**: Dynamic UI updates with smooth transitions
- **TweenAnimationBuilder**: Custom animations for logo and UI elements

### Favorites Feature

**FavoritesBloc** - State management for favorites
- Toggle favorite status for any product
- Persistent favorite state across the app
- Dedicated favorites page showing all favorited products
- Visual indicators on product cards and detail pages
- Integrated with `FavoritesBloc` using Flutter Bloc pattern

### State Management

- **Flutter Bloc** (`flutter_bloc: ^8.1.3`): Used for managing app state
  - `CartBloc`: Shopping cart state management
  - `FavoritesBloc`: Favorites state management
  - `HomeBloc`: Home screen data management
  - `ProductBloc`: Product detail management
  - `AuthBloc`: Authentication state

### Navigation

- **GoRouter** (`go_router: ^14.2.1`): Declarative routing with nested routes
- Shell routes for shared state providers
- Deep linking support

### Other Dependencies

- `http: ^1.2.2` - API communication
- `equatable: ^2.0.5` - Value equality for state objects
- `shared_preferences: ^2.2.2` - Local data persistence
- `flutter_svg: ^2.0.9` - SVG image support
- `smooth_page_indicator: ^1.1.0` - Animated page indicators

## Project Structure

```
lib/
├── core/
│   └── styles/
│       └── app_text_styles.dart      # App-wide text styles
├── routes/
│   └── app_router.dart                # Navigation configuration
├── screens/
│   ├── account/                       # Account screen
│   ├── auth/                          # Authentication (Login/Signup)
│   ├── cart/                          # Shopping cart
│   │   ├── bloc/                      # Cart state management
│   │   └── widgets/                   # Cart UI components
│   ├── explore/                       # Explore screen
│   ├── favorites/                     # Favorites feature
│   │   └── bloc/                      # Favorites state management
│   ├── shared/                        # Shared models and utilities
│   │   └── models/
│   │       └── product.dart           # Product data model
│   └── shop/                          # Shop/Home screen
│       ├── bloc/                      # Shop state management
│       ├── widgets/                   # Shop UI components
│       │   ├── product_card.dart      # Product card widget
│       │   ├── image_slider.dart      # Image slider widget
│       │   └── categories_section.dart # Categories widget
│       ├── home_shell.dart            # Main shell with providers
│       ├── shop_tab.dart              # Shop tab UI
│       └── product_detail_page.dart   # Product detail page
└── main.dart                          # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd test_app_grocery
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Usage

### Shopping Cart
- Browse products and tap to view details
- Add items to cart using the "Add to Basket" button
- Adjust quantities using +/- buttons when item is in cart
- Remove items by pressing the minus button when quantity is 1, or use "Remove from Cart" button

### Favorites
- Tap the heart icon on any product card or detail page to favorite/unfavorite
- View all favorites in the Favorites tab
- Favorites persist across app sessions

### Product Details
- Tap any product to view full details
- Expand/collapse product information and nutrition sections
- View multiple product images with swipeable slider
- Add to cart or adjust quantity directly from detail page

## Development

### Code Style
- The project uses `flutter_lints` for code quality
- Format on save is enabled (configured in `.vscode/settings.json`)
- Follow Flutter best practices and Dart style guide

### State Management Pattern
The app uses the BLoC (Business Logic Component) pattern:
- Events trigger state changes
- States are immutable
- UI rebuilds based on state changes
- Clear separation of business logic and presentation

## License

This project is private and not intended for publication.

## Notes

- Images are cached locally for offline viewing
- All network images use `CachedNetworkImage` with shimmer placeholders
- Animations are optimized for smooth 60fps performance
- State management ensures consistent data across all screens
