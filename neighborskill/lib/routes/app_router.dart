import 'package:flutter/material.dart';
import 'package:neighborskill/screens/auth/login_screen.dart';
import 'package:neighborskill/screens/auth/register_screen.dart';
import 'package:neighborskill/screens/auth/verification_screen.dart';
import 'package:neighborskill/screens/home/home_screen.dart';
import 'package:neighborskill/screens/onboarding/onboarding_screen.dart';
import 'package:neighborskill/screens/profile/profile_screen.dart';
import 'package:neighborskill/screens/profile/edit_profile_screen.dart';
import 'package:neighborskill/screens/map/map_screen.dart';
import 'package:neighborskill/screens/messaging/chat_list_screen.dart';
import 'package:neighborskill/screens/messaging/chat_screen.dart';
import 'package:neighborskill/screens/settings/settings_screen.dart';
import 'package:neighborskill/screens/splash_screen.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => SplashScreen());
      
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => OnboardingScreen());
        
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());
        
      case '/register':
        return MaterialPageRoute(builder: (_) => RegisterScreen());
        
      case '/verification':
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => VerificationScreen(
            phoneNumber: args?['phoneNumber'] ?? '',
            verificationId: args?['verificationId'] ?? '',
          ),
        );
        
      case '/home':
        return MaterialPageRoute(builder: (_) => HomeScreen());
        
      case '/map':
        return MaterialPageRoute(builder: (_) => MapScreen());
        
      case '/profile':
        final userId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => ProfileScreen(userId: userId),
        );
        
      case '/edit-profile':
        return MaterialPageRoute(builder: (_) => EditProfileScreen());
        
      case '/chats':
        return MaterialPageRoute(builder: (_) => ChatListScreen());
        
      case '/chat':
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(
            matchId: args['matchId'],
            otherUserId: args['otherUserId'],
          ),
        );
        
      case '/settings':
        return MaterialPageRoute(builder: (_) => SettingsScreen());
        
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}