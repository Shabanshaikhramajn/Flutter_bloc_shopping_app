
import 'package:go_router/go_router.dart';
import 'package:shopping_app/application/presentation/bottom_sheet/bottom_sheet.dart';
import 'package:shopping_app/application/presentation/history/history_screen.dart';
import 'package:shopping_app/application/presentation/home/home_screen.dart';
import 'package:shopping_app/application/presentation/login_screen/login_screen.dart';
import 'package:shopping_app/application/presentation/orders/orders_screen.dart';
import 'package:shopping_app/application/presentation/profile/profile_screen.dart';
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
    GoRoute(path: '/bottom_Sheet', builder: (context, state) => BottomSheet()),
    GoRoute(path: '/home_screen', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/orders_screen', builder: (context, state) => OrdersScreen()),
    GoRoute(path: '/history_screen', builder: (context, state) => HistoryScreen()),
    GoRoute(path: '/profile_screen', builder: (context, state) => ProfileScreen()),
  ],
);

class RouteNames {
  static const splashScreen = '/';
  static const loginScreen = '/login';
  static const registerScreen = '/register';
  static const bottomSheet = '/bottom_Sheet';
  static const homeScreen = '/home_screen';
  static const ordersScreen = '/orders_screen';
  static const profileScreen = '/profile_screen';
  static const historyScreen = '/history_screen';
}
