import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../providers/locale_provider.dart';
import '../../screens/talukas/taluka_list_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: true);
    final localeProvider = Provider.of<LocaleProvider>(context, listen: true);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dharashiv Social Services"),
        actions: [
          // 🔹 LANGUAGE BUTTON
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => localeProvider.toggleLanguage(),
          ),

          // 🔹 THEME BUTTON
          IconButton(
            icon: Icon(themeProvider.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => themeProvider.toggleTheme(),
          ),
        ],
      ),

      body: Center(
        child: ElevatedButton(
          child: const Text("View Talukas"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TalukaListScreen()),
            );
          },
        ),
      ),
    );
  }
}
