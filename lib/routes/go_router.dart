
import 'package:go_router/go_router.dart';
import 'package:shopping_app/application/presentation/bottom_sheet/bottom_sheet.dart';
import 'package:shopping_app/application/presentation/login_screen/login_screen.dart';
import 'package:shopping_app/application/presentation/registration_screen/registration_screen.dart';
import 'package:shopping_app/application/presentation/splash_screen/splash_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',

  routes: [
    GoRoute(path: '/', builder: (context, state) => SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => RegistrationScreen(),
    ),
    GoRoute(path: '/bottomsheet', builder: (context, state) => BottomSheet()),
  ],
);

class RouteNames {
  static const splashScreen = '/';
  static const loginScreen = '/login';
  static const registerScreen = '/register';
  static const bottomSheet = '/bottomsheet';
}
