# API Integration Guide

This guide shows how to integrate real APIs into the InsureClaim application.

## 🔄 Current Architecture

The app uses a **mock service layer** that simulates API responses:

```
UI (Screens) → Riverpod Providers → Mock Service → Mock Data
```

To integrate real APIs, replace the mock service with actual HTTP calls:

```
UI (Screens) → Riverpod Providers → API Service (Dio) → Real Backend
```

## 🔌 Setting Up Dio

### 1. Create API Service

```dart
// lib/services/api_service.dart
import 'package:dio/dio.dart';

class ApiService {
  late Dio _dio;
  static const String baseUrl = 'https://api.example.com';

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(AuthInterceptor());
    _dio.interceptors.add(LoggingInterceptor());
  }

  // Auth endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> loginWithGoogle(String token) async {
    try {
      final response = await _dio.post(
        '/auth/google',
        data: {'token': token},
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Policy endpoints
  Future<List<Map<String, dynamic>>> getPolicies() async {
    try {
      final response = await _dio.get('/policies');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getPolicyById(String id) async {
    try {
      final response = await _dio.get('/policies/$id');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Claim endpoints
  Future<List<Map<String, dynamic>>> getClaims() async {
    try {
      final response = await _dio.get('/claims');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> submitClaim(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/claims', data: data);
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> uploadDocument(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await _dio.post('/documents/upload', data: formData);
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.sendTimeout:
        return 'Send timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.badResponse:
        return error.response?.data['message'] ?? 'Bad response';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      case DioExceptionType.unknown:
        return 'Unknown error';
      default:
        return 'Error occurred';
    }
  }
}
```

### 2. Create Auth Interceptor

```dart
// lib/services/auth_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add auth token to headers
    final token = _getAuthToken(); // Get from secure storage
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Handle token refresh or logout
      _handleUnauthorized();
    }
    handler.next(err);
  }

  String? _getAuthToken() {
    // Retrieve from secure storage
    // return await secureStorage.read(key: 'auth_token');
    return null;
  }

  void _handleUnauthorized() {
    // Logout user and redirect to login
  }
}
```

### 3. Create Logging Interceptor

```dart
// lib/services/logging_interceptor.dart
import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('→ REQUEST[${options.method}] => PATH: ${options.path}');
    print('Headers: ${options.headers}');
    print('Data: ${options.data}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('← RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    print('Data: ${response.data}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('✗ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    print('Error: ${err.message}');
    handler.next(err);
  }
}
```

## 🔄 Update Providers

### Replace Mock Service with API Service

```dart
// lib/providers/providers.dart
import '../services/api_service.dart';

// Create API service provider
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

// Update auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(apiServiceProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  final ApiService _apiService;

  AuthNotifier(this._apiService) : super(const AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _apiService.login(email, password);
      final user = User(
        id: response['id'],
        email: response['email'],
        fullName: response['fullName'],
      );
      state = state.copyWith(
        isAuthenticated: true,
        user: user,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }
}

// Update policies provider
final policiesProvider = FutureProvider<List<Policy>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final response = await apiService.getPolicies();
  return response.map((p) => Policy.fromJson(p)).toList();
});

// Update claims provider
final claimsProvider = FutureProvider<List<Claim>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final response = await apiService.getClaims();
  return response.map((c) => Claim.fromJson(c)).toList();
});
```

## 📦 Update Models

Add JSON serialization to models:

```dart
// lib/models/models.dart
import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class Policy {
  final String id;
  final String policyNumber;
  final String type;
  // ... other fields

  Policy({
    required this.id,
    required this.policyNumber,
    required this.type,
    // ... other fields
  });

  factory Policy.fromJson(Map<String, dynamic> json) => _$PolicyFromJson(json);
  Map<String, dynamic> toJson() => _$PolicyToJson(this);
}

@JsonSerializable()
class Claim {
  final String id;
  final String claimNumber;
  final String status;
  // ... other fields

  Claim({
    required this.id,
    required this.claimNumber,
    required this.status,
    // ... other fields
  });

  factory Claim.fromJson(Map<String, dynamic> json) => _$ClaimFromJson(json);
  Map<String, dynamic> toJson() => _$ClaimToJson(this);
}
```

Generate JSON serialization:

```bash
flutter pub run build_runner build
```

## 🔐 Secure Storage

Store auth tokens securely:

```dart
// lib/services/secure_storage.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }

  static Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: 'refresh_token', value: token);
  }

  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: 'refresh_token');
  }
}
```

## 🧪 Testing API Integration

```dart
// test/services/api_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dio/dio.dart';
import 'package:insurance_claims_web/services/api_service.dart';

void main() {
  group('ApiService', () {
    late ApiService apiService;
    late MockDio mockDio;

    setUp(() {
      mockDio = MockDio();
      apiService = ApiService();
    });

    test('login returns user data on success', () async {
      final mockResponse = Response(
        data: {
          'id': '1',
          'email': 'test@example.com',
          'fullName': 'Test User',
        },
        statusCode: 200,
        requestOptions: RequestOptions(path: '/auth/login'),
      );

      when(mockDio.post('/auth/login', data: anyNamed('data')))
          .thenAnswer((_) async => mockResponse);

      final result = await apiService.login('test@example.com', 'password');
      expect(result['email'], 'test@example.com');
    });

    test('login throws error on failure', () async {
      when(mockDio.post('/auth/login', data: anyNamed('data')))
          .thenThrow(DioException(
        requestOptions: RequestOptions(path: '/auth/login'),
        error: 'Invalid credentials',
      ));

      expect(
        () => apiService.login('test@example.com', 'wrong'),
        throwsException,
      );
    });
  });
}
```

## 🚀 Environment Configuration

Create environment-specific configurations:

```dart
// lib/config/environment.dart
class Environment {
  static const String apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://api.example.com',
  );

  static const String apiKey = String.fromEnvironment(
    'API_KEY',
    defaultValue: '',
  );

  static const bool isProduction = bool.fromEnvironment(
    'IS_PRODUCTION',
    defaultValue: false,
  );
}
```

Run with environment variables:

```bash
flutter run --dart-define=API_URL=https://api.production.com \
            --dart-define=IS_PRODUCTION=true
```

## 📝 API Response Handling

```dart
// lib/models/api_response.dart
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? error;
  final int? statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.error,
    this.statusCode,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) {
    return ApiResponse(
      success: json['success'] ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }
}
```

## 🔄 Pagination

```dart
// lib/providers/pagination_provider.dart
final paginatedClaimsProvider = StateNotifierProvider<
    PaginationNotifier<Claim>,
    PaginationState<Claim>>((ref) {
  return PaginationNotifier(ref.watch(apiServiceProvider));
});

class PaginationNotifier<T> extends StateNotifier<PaginationState<T>> {
  final ApiService _apiService;
  int _currentPage = 1;

  PaginationNotifier(this._apiService)
      : super(PaginationState(items: [], isLoading: false, hasMore: true));

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading) return;

    state = state.copyWith(isLoading: true);
    try {
      final newItems = await _apiService.getClaims(page: _currentPage);
      _currentPage++;
      state = state.copyWith(
        items: [...state.items, ...newItems],
        isLoading: false,
        hasMore: newItems.isNotEmpty,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}

class PaginationState<T> {
  final List<T> items;
  final bool isLoading;
  final bool hasMore;

  PaginationState({
    required this.items,
    required this.isLoading,
    required this.hasMore,
  });

  PaginationState<T> copyWith({
    List<T>? items,
    bool? isLoading,
    bool? hasMore,
  }) {
    return PaginationState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
```

---

**Ready to integrate real APIs! 🚀**
