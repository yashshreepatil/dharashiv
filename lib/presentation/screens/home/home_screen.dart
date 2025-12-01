import 'package:flutter/material.dart';
import '../home/menu_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: MenuDrawer(onThemeToggle: () {  },), //SP changed here added the onthemetoggle method removed the const

      // -----------------------------
      // BODY WITH BACKGROUND IMAGE
      // -----------------------------
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/home_bg.png",   // <-- Change to your real image
              fit: BoxFit.cover,
            ),
          ),

          // Overlay content
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.2), // Slight overlay
            ),
          ),

          // Menu Button + Center Content
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -----------------------------
                // HAMBURGER MENU BUTTON
                // -----------------------------
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 10),
                  child: InkWell(
                    onTap: () {
                      _scaffoldKey.currentState!.openDrawer();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(Icons.menu, color: Colors.orange),
                    ),
                  ),
                ),

                const Spacer(),

                // -----------------------------
                // TITLE TEXT
                // -----------------------------
                Center(
                  child: Text(
                    "Dharashiv Lok Sabha",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          blurRadius: 8,
                        )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // -----------------------------
                // BUTTONS
                // -----------------------------
                Center(child: mainButton("RAISE COMPLAINT", () {
                  Navigator.pushNamed(context, "/complaints");
                })),

                const SizedBox(height: 15),

                Center(child: mainButton("BOOK APPOINTMENT", () {
                  Navigator.pushNamed(context, "/appointments");
                })),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),

      // -----------------------------
      // BOTTOM NAVIGATION BAR
      // -----------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color.fromARGB(255, 255, 129, 3),
        unselectedItemColor: const Color.fromARGB(255, 238, 175, 127),//sp changed

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.campaign), label: "Complaints"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month), label: "Appointments"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],

        onTap: (index) {
          setState(() => _selectedIndex = index);

          if (index == 1) {
            Navigator.pushNamed(context, "/complaints");
          } else if (index == 2) {
            Navigator.pushNamed(context, "/appointments");
          } else if (index == 3) {
            Navigator.pushNamed(context, "/profile");
          }
        },
      ),
    );
  }

  // -----------------------------
  // REUSABLE ORANGE BUTTON
  // -----------------------------
  Widget mainButton(String label, VoidCallback onTap) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        foregroundColor: Colors.orange,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onTap,
      child: Text(label,
          style: const TextStyle(color: Colors.orange, fontSize: 16)),
    );
  }
}
