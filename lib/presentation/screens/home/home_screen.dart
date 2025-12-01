import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/language_notifier.dart';
import '../../screens/talukas/taluka_list_screen.dart';
import 'menu_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final language = Provider.of<LanguageNotifier>(context).languageCode;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const MenuDrawer(),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/bg.jpg",
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.25),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drawer Button
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 10),
                  child: InkWell(
                    onTap: () {
                      _scaffoldKey.currentState!.openDrawer();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(Icons.menu, color: Colors.white),
                    ),
                  ),
                ),

                const Spacer(),

                Center(
                  child: Text(
                    "Dharashiv Lok Sabha",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(color: Colors.black, blurRadius: 8),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ============================
                // RAISE COMPLAINT BUTTON
                // ============================
                Center(
                  child: mainButton(
                    "RAISE COMPLAINT",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TalukaListScreen(selectedLanguage: language),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

                // ============================
                // BOOK APPOINTMENT BUTTON
                // ============================
                Center(
                  child: mainButton(
                    "BOOK APPOINTMENT",
                    () {
                      // You can link appointment page later
                    },
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BUTTON WIDGET
  Widget mainButton(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 250,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
