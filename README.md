# RedRocket Test Task

- Login with email and password validation
- Secure token storage (Flutter Secure Storage)
- Automatic token verification on app start
- Protected routes (Auth Guard)
- Logout with data cleanup
- State management with Cubit
- Mock API for testing

##  Test Credentials

Use these credentials to login:

- `test@example.com` | `123456` | Test User 
- `user@test.com` | `password` | John Doe |


# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

## Main Dependencies

- **flutter_bloc** - State management
- **flutter_secure_storage** - Secure token storage
- **auto_route** - Type-safe navigation
- **get_it** - Dependency injection
- **dio** - HTTP client
- **flutter_screenutil** - Responsive UI

## 🔄 How It Works

1 - Launch 
2 - Check token 
3 - SplashScreen
3.1 - Token exists → MainScreen
3.2 - No token → LoginScreen
```
