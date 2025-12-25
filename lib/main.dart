import 'package:bingwa_sokoni_demo/shared/widgets/sidebar_navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_colors.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/offers/providers/bundle_offers_provider.dart';
import 'features/offers/screens/offers_screen.dart';
import 'features/quick_dial/screens/quick_dial_screen.dart';

void main() {
  runApp(const BingwaSokoniApp());
}

class BingwaSokoniApp extends StatelessWidget {
  const BingwaSokoniApp({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BundleOffersProvider()),
      ],
      child: MaterialApp.router(
        title: 'Bingwa Sokoni',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.darkBackground,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.darkSurface,
            elevation: 0,
            centerTitle: false,
          ),
        ),
        routerConfig: _buildRouter(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
  
  GoRouter _buildRouter() {
  return GoRouter(
    redirect: (context, state) {
      final authProvider = context.read<AuthProvider>();
      final isLoggedIn = authProvider.isLoggedIn;
      
      if (!isLoggedIn && 
          !state.uri.path.startsWith('/login') &&
          !state.uri.path.startsWith('/register')) {
        return '/login';
      }
      
      if (isLoggedIn && 
          (state.uri.path.startsWith('/login') ||
           state.uri.path.startsWith('/register'))) {
        return '/home';
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/offers',
        name: 'offers',
        builder: (context, state) => const OffersScreen(),
      ),
      GoRoute(
        path: '/quick-dial',
        name: 'quickDial',
        builder: (context, state) => QuickDialScreen(),
      ),
      // Add missing routes
      GoRoute(
        path: '/auto-renewal',
        name: 'autoRenewal',
        builder: (context, state) => const PlaceholderScreen(title: 'Auto Renewal'),
      ),
      GoRoute(
        path: '/site-link',
        name: 'siteLink',
        builder: (context, state) => const PlaceholderScreen(title: 'Site Link'),
      ),
      GoRoute(
        path: '/subscriptions',
        name: 'subscriptions',
        builder: (context, state) => const PlaceholderScreen(title: 'Subscriptions'),
      ),
      GoRoute(
        path: '/auto-replies',
        name: 'autoReplies',
        builder: (context, state) => const PlaceholderScreen(title: 'Auto Replies'),
      ),
      GoRoute(
        path: '/hybrid-connect',
        name: 'hybridConnect',
        builder: (context, state) => const PlaceholderScreen(title: 'Hybrid Connect'),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const PlaceholderScreen(title: 'Settings'),
      ),
      GoRoute(
        path: '/check-updates',
        name: 'checkUpdates',
        builder: (context, state) => const PlaceholderScreen(title: 'Check Updates'),
      ),
      GoRoute(
        path: '/',
        redirect: (context, state) => '/home',
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Text('Page not found: ${state.uri.path}'),
        ),
      );
    },
  );
}
}

