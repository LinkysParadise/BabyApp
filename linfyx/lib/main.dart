import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:linfyx/providers/auth_provider.dart';
import 'package:linfyx/screens/auth_screen.dart';
import 'package:linfyx/screens/chat_screen.dart';
import 'package:linfyx/screens/daily_screen.dart';
import 'package:linfyx/screens/gallery_screen.dart';
import 'package:linfyx/screens/home_screen.dart';
import 'package:linfyx/screens/splash_screen.dart';
import 'package:linfyx/services/firebase_service.dart';
import 'package:linfyx/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initializeFirebase();
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Linfyx',
      theme: AppTheme.theme,
      home: AuthWrapper(),
      routes: {
        '/home': (context) => HomeScreen(),
        '/chat': (context) => ChatScreen(),
        '/gallery': (context) => GalleryScreen(),
        '/daily': (context) => DailyScreen(),
      },
    );
  }
}

class AuthWrapper extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateChangesProvider);

    return authState.when(
      data: (user) {
        if (user != null) {
          return HomeScreen();
        }
        return AuthScreen();
      },
      loading: () => SplashScreen(),
      error: (err, stack) => Scaffold(
        body: Center(
          child: Text('Something went wrong!'),
        ),
      ),
    );
  }
}
