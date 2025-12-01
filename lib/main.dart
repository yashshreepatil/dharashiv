import 'package:dharashiv_social_services/presentation/screens/forgot/forgot_password_page.dart';
import 'package:dharashiv_social_services/presentation/screens/home/home_screen.dart';
import 'package:dharashiv_social_services/presentation/screens/register/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/services/auth_provider.dart';
import 'presentation/screens/login/login_screen.dart';
import 'providers/theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()), // <--- add this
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
      themeMode: themeProvider.themeMode, // <-- listen here
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => LoginScreen(),
        "/register": (context) => RegisterPage(),
        "/forgot": (context) => ForgotPasswordPage(),
        "/home": (context) => HomePage(),
      },
    );
  }
}
