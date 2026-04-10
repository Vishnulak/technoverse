# Development Guide - InsureClaim

## 🚀 Quick Start

### 1. Environment Setup

```bash
# Verify Flutter installation
flutter --version

# Get dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Run on Firefox
flutter run -d firefox

# Run on Edge
flutter run -d edge
```

### 2. Development Server

```bash
# Start with hot reload enabled
flutter run -d chrome --verbose

# Run with specific port
flutter run -d chrome --web-port 8080
```

### 3. Build for Production

```bash
# Build web release
flutter build web --release

# Build with specific target
flutter build web --release --target lib/main.dart
```

## 📁 File Organization

### Adding a New Screen

1. **Create the screen file**:
```dart
// lib/screens/new_feature/new_screen.dart
import 'package:flutter/material.dart';
import '../../config/theme.dart';

class NewScreen extends StatelessWidget {
  const NewScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('New Screen', style: AppTextStyles.heading1(context)),
      ),
    );
  }
}
```

2. **Add route in router.dart**:
```dart
GoRoute(
  path: '/new-screen',
  name: 'new-screen',
  builder: (context, state) => const NewScreen(),
),
```

3. **Navigate to it**:
```dart
context.pushNamed('new-screen');
// or
context.go('/new-screen');
```

### Adding a New Widget

1. **Create the widget file**:
```dart
// lib/widgets/new_widget.dart
import 'package:flutter/material.dart';
import '../config/theme.dart';

class NewWidget extends StatelessWidget {
  final String title;

  const NewWidget({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Text(title, style: AppTextStyles.heading3(context)),
    );
  }
}
```

2. **Use in screens**:
```dart
import '../../widgets/new_widget.dart';

// In build method
NewWidget(title: 'Example')
```

### Adding State with Riverpod

1. **Create provider in providers.dart**:
```dart
// Simple state
final counterProvider = StateProvider<int>((ref) => 0);

// Async data
final dataProvider = FutureProvider<List<Item>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return MockService.getData();
});

// Complex state
final formProvider = StateNotifierProvider<FormNotifier, FormState>((ref) {
  return FormNotifier();
});

class FormNotifier extends StateNotifier<FormState> {
  FormNotifier() : super(FormState());

  void updateField(String value) {
    state = state.copyWith(field: value);
  }
}
```

2. **Use in widgets**:
```dart
// Read state
final count = ref.watch(counterProvider);

// Watch async data
final dataAsync = ref.watch(dataProvider);

// Update state
ref.read(counterProvider.notifier).state++;
ref.read(formProvider.notifier).updateField('value');

// Conditional rendering
dataAsync.when(
  data: (data) => Text('Data: $data'),
  loading: () => const CircularProgressIndicator(),
  error: (error, stack) => Text('Error: $error'),
)
```

## 🎨 Styling Guidelines

### Using the Design System

```dart
// Colors
Container(
  color: AppColors.primaryCTA,
  border: Border.all(color: AppColors.borderMedium),
)

// Spacing
Padding(
  padding: const EdgeInsets.all(AppSpacing.lg),
  child: child,
)

// Border Radius
BorderRadius.circular(AppRadius.card)

// Text Styles
Text('Heading', style: AppTextStyles.heading1(context))
Text('Body', style: AppTextStyles.bodyMedium(context))

// Shadows
BoxShadow: AppShadows.medium

// Durations
Duration: AppDurations.normal

// Curves
Curve: AppCurves.easeOutCubic
```

### Responsive Design

```dart
@override
Widget build(BuildContext context) {
  final isMobile = MediaQuery.of(context).size.width < 600;
  final isTablet = MediaQuery.of(context).size.width < 1024;
  final screenWidth = MediaQuery.of(context).size.width;

  return Column(
    children: [
      if (!isMobile) ...[
        // Desktop-only content
      ],
      if (isTablet) ...[
        // Tablet-specific content
      ],
      SizedBox(
        width: isMobile ? screenWidth * 0.9 : screenWidth * 0.5,
        child: child,
      ),
    ],
  );
}
```

## 🎬 Animation Patterns

### Page Transitions

```dart
// In router.dart
GoRoute(
  path: '/new-page',
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      child: const NewPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: AppCurves.easeOutCubic,
            )),
            child: child,
          ),
        );
      },
    );
  },
)
```

### Button Animations

```dart
class AnimatedButton extends StatefulWidget {
  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppDurations.fast,
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 0.96).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Container(
          // Button content
        ),
      ),
    );
  }
}
```

### Loading Animations

```dart
// Use ShimmerLoader for loading states
ShimmerLoader(
  width: double.infinity,
  height: 100,
  borderRadius: AppRadius.card,
)

// Or custom shimmer
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          begin: Alignment(-1 - _animation.value, 0),
          end: Alignment(1 - _animation.value, 0),
          colors: [
            AppColors.secondarySurface,
            AppColors.cardSurfaceLight,
            AppColors.secondarySurface,
          ],
        ).createShader(bounds);
      },
      child: Container(color: AppColors.secondarySurface),
    );
  },
)
```

## 🧪 Testing

### Unit Tests

```dart
// test/models/policy_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:insurance_claims_web/models/models.dart';

void main() {
  group('Policy', () {
    test('creates policy with correct values', () {
      final policy = Policy.mock();
      expect(policy.type, 'Auto');
      expect(policy.status, 'Active');
    });
  });
}
```

### Widget Tests

```dart
// test/widgets/primary_button_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:insurance_claims_web/widgets/primary_button.dart';

void main() {
  testWidgets('PrimaryButton renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            label: 'Test',
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
  });
}
```

## 🔍 Debugging

### Enable Debug Logging

```dart
// In main.dart
void main() {
  // Enable debug logging
  debugPrintBeginFrameBanner = true;
  debugPrintEndFrameBanner = true;

  runApp(const ProviderScope(child: MyApp()));
}
```

### Use DevTools

```bash
# Open DevTools
flutter pub global activate devtools
devtools

# Or use in browser
# http://localhost:9100
```

### Inspect Widget Tree

```dart
// Add to any widget
debugPrintBeginFrameBanner = true;
debugPrintEndFrameBanner = true;

// Or use Inspector in DevTools
```

## 📊 Performance Optimization

### Use const Constructors

```dart
// Good
const SizedBox(height: 16)
const Icon(Icons.check)

// Avoid
SizedBox(height: 16)
Icon(Icons.check)
```

### Use Consumer/Selector

```dart
// Efficient - only rebuilds when value changes
Consumer(
  builder: (context, ref, child) {
    final value = ref.watch(provider);
    return Text(value);
  },
)

// More efficient - only rebuilds when selected value changes
Selector(
  selector: (context, ref) => ref.watch(provider).name,
  builder: (context, name, child) {
    return Text(name);
  },
)
```

### Lazy Load Images

```dart
Image.network(
  url,
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return const ShimmerLoader();
  },
)
```

## 🚀 Deployment

### Build for Web

```bash
# Build release
flutter build web --release

# Build with specific target
flutter build web --release --target lib/main.dart

# Build with specific base href
flutter build web --release --base-href /insurance-claims/
```

### Deploy to Firebase Hosting

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Initialize Firebase
firebase init hosting

# Deploy
firebase deploy --only hosting
```

### Deploy to Netlify

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
netlify deploy --prod --dir=build/web
```

## 📝 Code Style

### Naming Conventions

```dart
// Classes: PascalCase
class PolicyCard {}

// Variables/Functions: camelCase
final policyId = 'POL-001';
void updatePolicy() {}

// Constants: camelCase
const defaultTimeout = Duration(seconds: 30);

// Private: _leadingUnderscore
class _PrivateClass {}
void _privateMethod() {}
```

### File Organization

```dart
// 1. Imports
import 'package:flutter/material.dart';
import '../config/theme.dart';

// 2. Constants
const _defaultPadding = 16.0;

// 3. Class definition
class MyWidget extends StatelessWidget {
  // 4. Properties
  final String title;

  // 5. Constructor
  const MyWidget({required this.title});

  // 6. Build method
  @override
  Widget build(BuildContext context) {
    return Container();
  }

  // 7. Helper methods
  void _helperMethod() {}
}
```

## 🔗 Useful Commands

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Format code
dart format lib/

# Analyze code
dart analyze

# Run tests
flutter test

# Generate coverage
flutter test --coverage

# Build web
flutter build web --release

# Serve web locally
cd build/web && python -m http.server 8000
```

## 📚 Resources

- [Flutter Web Documentation](https://flutter.dev/docs/get-started/web)
- [Riverpod Documentation](https://riverpod.dev)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Material Design 3](https://m3.material.io/)
- [Flutter Performance](https://flutter.dev/docs/perf)

---

**Happy coding! 🎉**
