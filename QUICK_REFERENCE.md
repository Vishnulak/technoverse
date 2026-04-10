# Quick Reference Guide

## 🚀 Quick Start

```bash
# Get dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Build for production
flutter build web --release
```

## 📁 File Locations

| Component | Location |
|-----------|----------|
| Colors | `lib/config/theme.dart` |
| Typography | `lib/config/theme.dart` |
| Spacing | `lib/config/theme.dart` |
| Routes | `lib/config/router.dart` |
| Models | `lib/models/models.dart` |
| Providers | `lib/providers/providers.dart` |
| Mock Data | `lib/services/mock_service.dart` |
| Screens | `lib/screens/` |
| Widgets | `lib/widgets/` |

## 🎨 Using the Design System

### Colors
```dart
AppColors.primaryCTA           // #4A90D9
AppColors.success              // #10B981
AppColors.error                // #EF4444
AppColors.textPrimary          // #1F2937
AppColors.borderMedium         // #D1EAF8
```

### Spacing
```dart
AppSpacing.xs   // 4px
AppSpacing.sm   // 8px
AppSpacing.md   // 12px
AppSpacing.lg   // 16px
AppSpacing.xl   // 24px
AppSpacing.xxl  // 32px
```

### Border Radius
```dart
AppRadius.card      // 16px
AppRadius.input     // 12px
AppRadius.button    // 12px
AppRadius.chip      // 24px
AppRadius.avatar    // 50%
```

### Text Styles
```dart
AppTextStyles.heading1(context)
AppTextStyles.heading2(context)
AppTextStyles.heading3(context)
AppTextStyles.bodyLarge(context)
AppTextStyles.bodyMedium(context)
AppTextStyles.bodySmall(context)
AppTextStyles.label(context)
AppTextStyles.button(context)
```

### Shadows
```dart
AppShadows.small
AppShadows.medium
AppShadows.large
AppShadows.blueTinted
```

### Durations
```dart
AppDurations.fast       // 150ms
AppDurations.normal     // 300ms
AppDurations.slow       // 500ms
AppDurations.verySlow   // 800ms
```

### Curves
```dart
AppCurves.easeOutCubic
AppCurves.easeInOutCubic
AppCurves.elasticOut
AppCurves.backOut
```

## 🧩 Common Widgets

### PrimaryButton
```dart
PrimaryButton(
  label: 'Submit',
  onPressed: () {},
  isLoading: false,
  isSuccess: false,
  isDisabled: false,
)
```

### AnimatedTextField
```dart
AnimatedTextField(
  label: 'Email',
  hint: 'Enter your email',
  controller: controller,
  keyboardType: TextInputType.emailAddress,
  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
  showCharCounter: true,
  maxLength: 100,
)
```

### ShimmerLoader
```dart
ShimmerLoader(
  width: double.infinity,
  height: 100,
  borderRadius: AppRadius.card,
  isCircle: false,
)
```

### PolicyCard
```dart
PolicyCard(
  policy: policy,
  index: 0,
)
```

## 🔄 State Management

### Watch State
```dart
final value = ref.watch(provider);
```

### Update State
```dart
ref.read(provider.notifier).updateValue(newValue);
```

### Async Data
```dart
ref.watch(asyncProvider).when(
  data: (data) => Text('$data'),
  loading: () => const CircularProgressIndicator(),
  error: (error, stack) => Text('Error: $error'),
)
```

### Consumer Widget
```dart
Consumer(
  builder: (context, ref, child) {
    final value = ref.watch(provider);
    return Text('$value');
  },
)
```

## 🧭 Navigation

### Push Screen
```dart
context.pushNamed('route-name');
context.pushNamed('route-name', pathParameters: {'id': '123'});
context.pushNamed('route-name', queryParameters: {'tab': 'claims'});
```

### Go to Screen
```dart
context.go('/home');
context.go('/policy/123');
```

### Pop Screen
```dart
context.pop();
```

## 📱 Responsive Design

### Check Screen Size
```dart
final isMobile = MediaQuery.of(context).size.width < 600;
final isTablet = MediaQuery.of(context).size.width < 1024;
final screenWidth = MediaQuery.of(context).size.width;
```

### Responsive Padding
```dart
EdgeInsets.all(isMobile ? AppSpacing.lg : AppSpacing.xl)
```

### Responsive Grid
```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
    crossAxisSpacing: AppSpacing.lg,
    mainAxisSpacing: AppSpacing.lg,
  ),
  itemBuilder: (context, index) => child,
)
```

## 🎬 Animations

### Scale Animation
```dart
ScaleTransition(
  scale: Tween<double>(begin: 1.0, end: 0.96).animate(
    CurvedAnimation(parent: controller, curve: Curves.easeInOut),
  ),
  child: child,
)
```

### Fade Animation
```dart
FadeTransition(
  opacity: animation,
  child: child,
)
```

### Slide Animation
```dart
SlideTransition(
  position: Tween<Offset>(begin: Offset(0, 1), end: Offset.zero).animate(
    CurvedAnimation(parent: controller, curve: AppCurves.easeOutCubic),
  ),
  child: child,
)
```

### AnimatedSwitcher
```dart
AnimatedSwitcher(
  duration: AppDurations.normal,
  transitionBuilder: (child, animation) {
    return FadeTransition(opacity: animation, child: child);
  },
  child: isLoading ? loadingWidget : contentWidget,
)
```

## 🔍 Debugging

### Print Debug Info
```dart
print('Debug: $value');
debugPrint('Debug: $value');
```

### Enable Debug Logging
```dart
debugPrintBeginFrameBanner = true;
debugPrintEndFrameBanner = true;
```

### Use DevTools
```bash
devtools
# http://localhost:9100
```

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Run Specific Test
```bash
flutter test test/widgets/button_test.dart
```

### Generate Coverage
```bash
flutter test --coverage
```

## 📦 Common Imports

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../config/theme.dart';
import '../providers/providers.dart';
import '../widgets/primary_button.dart';
```

## 🔗 Useful Links

- [Flutter Docs](https://flutter.dev/docs)
- [Riverpod Docs](https://riverpod.dev)
- [GoRouter Docs](https://pub.dev/packages/go_router)
- [Material Design 3](https://m3.material.io/)
- [Dart Docs](https://dart.dev/guides)

## 💡 Tips & Tricks

### Use const Constructors
```dart
// Good
const SizedBox(height: 16)

// Avoid
SizedBox(height: 16)
```

### Use Selector for Performance
```dart
Selector(
  selector: (context, ref) => ref.watch(provider).name,
  builder: (context, name, child) => Text(name),
)
```

### Responsive Sizing
```dart
// Calculate based on screen width
final padding = MediaQuery.of(context).size.width * 0.05;
```

### Lazy Load Lists
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemTile(items[index]),
)
```

### Handle Errors Gracefully
```dart
try {
  // API call
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Error: $e')),
  );
}
```

## 🚀 Performance Checklist

- ✅ Use const constructors
- ✅ Use Selector for fine-grained rebuilds
- ✅ Lazy load images
- ✅ Use ListView.builder for long lists
- ✅ Avoid rebuilding entire widgets
- ✅ Use proper animation curves
- ✅ Profile with DevTools

## 📝 Code Style

### Naming
```dart
class PolicyCard {}           // PascalCase
final policyId = 'POL-001';   // camelCase
const defaultTimeout = 30;    // camelCase
void _privateMethod() {}      // _leadingUnderscore
```

### File Organization
```dart
// 1. Imports
import 'package:flutter/material.dart';

// 2. Constants
const _defaultPadding = 16.0;

// 3. Class
class MyWidget extends StatelessWidget {
  // 4. Properties
  final String title;

  // 5. Constructor
  const MyWidget({required this.title});

  // 6. Build
  @override
  Widget build(BuildContext context) => Container();

  // 7. Helpers
  void _helper() {}
}
```

---

**Keep this handy while developing! 📌**
