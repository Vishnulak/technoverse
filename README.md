# InsureClaim - Production-Grade Flutter Web Application

A premium, modern, and trustworthy AI-powered insurance claims management platform built with Flutter Web.

## 🎯 Overview

InsureClaim is a production-grade Flutter Web application designed for managing insurance policies and claims. It features:

- **Premium Design System** - Blue-tinted color palette with glassmorphic elements
- **Responsive Layout** - Mobile-first design with tablet and desktop breakpoints
- **Smooth Animations** - Page transitions, micro-interactions, and loading states
- **State Management** - Riverpod for efficient state handling
- **Mock API** - Fully functional demo with realistic data and delays
- **Accessibility** - WCAG AA compliant with semantic labels

## 📋 Project Structure

```
lib/
├── config/
│   ├── theme.dart          # Design system, colors, typography
│   └── router.dart         # GoRouter configuration
├── models/
│   └── models.dart         # Data models (Policy, Claim, User)
├── providers/
│   └── providers.dart      # Riverpod state management
├── services/
│   └── mock_service.dart   # Mock API responses
├── screens/
│   ├── splash_screen.dart
│   ├── auth/
│   │   └── login_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── policy/
│   │   └── policy_detail_screen.dart
│   └── claim/
│       ├── claim_form_screen.dart
│       ├── claim_processing_screen.dart
│       ├── claim_result_screen.dart
│       └── claim_history_screen.dart
├── widgets/
│   ├── primary_button.dart
│   ├── animated_text_field.dart
│   ├── shimmer_loader.dart
│   ├── policy_card.dart
│   └── ...
├── layout/
│   └── app_shell.dart      # Persistent sidebar + top bar
└── main.dart
```

## 🎨 Design System

### Color Palette
- **Primary Background**: #FFFFFF
- **Card Surface**: #E8F4FD / #D1EAF8
- **Primary CTA**: #4A90D9 → #2176AE (gradient)
- **Deep Heading**: #1A3C6E
- **Secondary Surface**: #F5F7FA
- **Status Colors**: Success (#10B981), Warning (#F59E0B), Error (#EF4444)

### Typography
- **Headings**: Poppins (700, 600 weights)
- **Body**: Inter (400 weight)
- **Labels**: Inter (600 weight, uppercase)

### Responsive Breakpoints
- **Mobile**: < 600px (single column, bottom nav)
- **Tablet**: 600-1024px (2-column grid, collapsible sidebar)
- **Desktop**: > 1024px (3-column grid, fixed sidebar)

## 🚀 Getting Started

### Prerequisites
- Flutter 3.0+
- Dart 3.0+

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd insurance_claims_web

# Get dependencies
flutter pub get

# Run the app
flutter run -d chrome  # or your preferred web browser
```

### Build for Production

```bash
# Build web release
flutter build web --release

# Serve locally
cd build/web
python -m http.server 8000
```

## 📱 Responsive Design

The app uses `MediaQuery` for all responsive calculations:

```dart
final isMobile = MediaQuery.of(context).size.width < 600;
final isTablet = MediaQuery.of(context).size.width < 1024;
```

All dimensions are calculated relative to screen size, never hardcoded.

## 🎬 Animations & Micro-Interactions

### Page Transitions
- FadeTransition + SlideTransition (bottom-to-top)
- Duration: 300ms with easeOutCubic curve

### Button Interactions
- Scale to 0.96 on tap (80ms down, 120ms up)
- Hover effect: translateY(-4px) with border deepening

### Form Fields
- Border color animates gray→blue on focus (200ms)
- Label floats up on focus
- Error state shakes horizontally

### Loading States
- Custom shimmer skeleton (animated gradient sweep)
- Never uses plain CircularProgressIndicator

## 🔐 State Management

Using Riverpod for efficient, testable state management:

```dart
// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

// Policies Provider
final policiesProvider = FutureProvider<List<Policy>>((ref) async {
  return MockService.getMockPolicies();
});

// Claim Form Provider
final claimFormProvider = StateNotifierProvider<ClaimFormNotifier, ClaimFormState>((ref) {
  return ClaimFormNotifier();
});
```

## 📊 Mock Data

All API responses are mocked with realistic delays:

```dart
// Simulates 1-2 second API calls
await Future.delayed(const Duration(seconds: 1));
return MockService.getMockPolicies();
```

Mock data includes:
- 4 sample policies (Auto, Health, Travel, Home)
- 4 sample claims with various statuses
- User profile information

## 🎯 Key Features

### 1. Splash Screen
- Animated gradient background
- Logo with scale animation
- Auto-navigation after 3 seconds

### 2. Authentication
- Email + Password login
- Google OAuth tab
- Mobile OTP tab
- Loading and error states

### 3. Home Dashboard
- Greeting with user avatar
- Quick stats cards
- Responsive policy grid (1/2/3 columns)
- Recent claims list

### 4. Policy Management
- Policy cards with coverage progress
- Hover animations and elevation
- Policy detail view with coverage breakdown
- "Raise Claim" action

### 5. Claim Form
- 3-step multi-step form
- Animated progress indicator
- Document upload zone
- Payment method selection

### 6. Claim Processing
- Vertical timeline stepper
- Animated step transitions
- Real-time status updates
- Auto-navigation on completion

### 7. Claim Results
- Approved/Rejected/Under Review states
- Animated result icons
- Claim details breakdown
- Action buttons

### 8. Claim History
- Status filter tabs
- Color-coded status pills
- Expandable claim tiles
- Sortable list

## 🎨 Reusable Widgets

### PrimaryButton
- 4 states: idle, loading, success, disabled
- AnimatedSwitcher for state transitions
- Scale animation on tap

### AnimatedTextField
- Focus animation (border color)
- Label float animation
- Error shake animation
- Character counter support

### ShimmerLoader
- Animated gradient sweep
- Customizable dimensions
- Circle and rectangle shapes

### PolicyCard
- Hover elevation animation
- Coverage progress bar
- Status badge
- Responsive layout

## 🔧 Configuration

### Theme Customization

Edit `lib/config/theme.dart`:

```dart
class AppColors {
  static const Color primaryCTA = Color(0xFF4A90D9);
  // ... customize colors
}

class AppSpacing {
  static const double lg = 16;
  // ... customize spacing
}
```

### Router Configuration

Edit `lib/config/router.dart` to add/modify routes:

```dart
GoRoute(
  path: '/new-route',
  name: 'new-route',
  builder: (context, state) => const NewScreen(),
),
```

## 📈 Performance Optimization

- **Const Constructors**: Used throughout for better performance
- **Consumer/Selector**: Fine-grained rebuilds with Riverpod
- **Lazy Pagination**: Ready for list pagination
- **Image Optimization**: Lazy loading for images
- **Code Splitting**: Modular screen structure

## ♿ Accessibility

- Semantic labels on all interactive elements
- WCAG AA contrast ratios
- Keyboard focus indicators
- Screen reader support
- Proper heading hierarchy

## 🌐 Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers

## 📝 Development Guidelines

### Adding a New Screen

1. Create screen file in `lib/screens/`
2. Add route in `lib/config/router.dart`
3. Use `AppTextStyles` for typography
4. Use `AppSpacing` for dimensions
5. Use `AppColors` for colors

### Adding a New Widget

1. Create widget file in `lib/widgets/`
2. Use `AppTheme` for styling
3. Implement animations with `AnimationController`
4. Make it responsive with `MediaQuery`

### Adding State

1. Create provider in `lib/providers/providers.dart`
2. Use Riverpod `StateNotifierProvider` or `FutureProvider`
3. Mock data in `lib/services/mock_service.dart`

## 🐛 Troubleshooting

### App not loading
- Clear browser cache: `Ctrl+Shift+Delete`
- Run `flutter clean && flutter pub get`
- Restart dev server

### Animations stuttering
- Check browser performance: DevTools → Performance
- Reduce animation complexity
- Use `const` constructors

### Responsive layout issues
- Test with different screen sizes
- Check `MediaQuery` breakpoints
- Verify `LayoutBuilder` usage

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Material Design 3](https://m3.material.io/)

## 📄 License

This project is provided as-is for demonstration purposes.

## 🤝 Contributing

Contributions are welcome! Please follow the existing code style and structure.

---

**Built with ❤️ using Flutter Web**
