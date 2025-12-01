import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/services/auth_provider.dart';
import 'presentation/screens/login/login_screen.dart';
import 'presentation/screens/register/register_screen.dart';
import 'presentation/screens/forgot/forgot_password_page.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/home/theme_provider.dart';
import 'providers/taluka_provider.dart';
import 'core/utils/language_notifier.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => TalukaProvider()),
        ChangeNotifierProvider(create: (_) => LanguageNotifier()),
        
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode,

      initialRoute: "/login",
      routes: {
        "/login": (context) => LoginScreen(),
        "/register": (context) => RegisterPage(),
        "/forgot": (context) => ForgotPasswordPage(),
        "/home": (context) => HomePage(),
      },
    );
  }
}
