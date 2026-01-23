import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/theme.dart';
import 'utils/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_child_screen.dart';
import 'screens/security_screen.dart';
import 'screens/notification_settings_screen.dart';
import 'screens/appearance_settings_screen.dart';
import 'screens/help_center_screen.dart';
import 'screens/privacy_policy_screen.dart';
import 'screens/terms_screen.dart';
import 'screens/rate_app_screen.dart';
import 'screens/development_tracking_screen.dart';
import 'screens/articles_screen.dart';
import 'screens/videos_screen.dart';
import 'screens/consultation_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://frbzhpfnwxcosygtnywo.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZyYnpocGZud3hjb3N5Z3RueXdvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjkwNTEyNDIsImV4cCI6MjA4NDYyNzI0Mn0.YtXNNynfmJUi4voMJdGewZs8MkjMuErB1YJsvDDcXOU',
  );
  
  runApp(
    ChangeNotifierProvider(create: (_) => AuthService(), child: const MyApp()),
  );
}

// Global Supabase client accessor
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parenting Digital',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: Consumer<AuthService>(
        builder: (context, authService, _) {
          return authService.isLoggedIn
              ? const HomeScreen()
              : const LoginScreen();
        },
      ),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/add-child': (context) => const AddChildScreen(),
        '/development-tracking': (context) => const DevelopmentTrackingScreen(),
        '/articles': (context) => const ArticlesScreen(),
        '/videos': (context) => const VideosScreen(),
        '/consultation': (context) => const ConsultationScreen(),
        '/security': (context) => const SecurityScreen(),
        '/notifications': (context) => const NotificationSettingsScreen(),
        '/appearance': (context) => const AppearanceSettingsScreen(),
        '/help': (context) => const HelpCenterScreen(),
        '/privacy-policy': (context) => const PrivacyPolicyScreen(),
        '/terms': (context) => const TermsScreen(),
        '/rate-app': (context) => const RateAppScreen(),
      },
    );
  }
}
