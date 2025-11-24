import 'package:flutter/material.dart';
import 'presentation/screens/register/register_screen.dart';

void main() {
  runApp(const DesignTestApp());
}

class DesignTestApp extends StatelessWidget {
  const DesignTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const RegisterScreen(),
    );
  }
}
