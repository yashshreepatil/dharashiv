import 'package:dharashiv_social_services/core/utils/language_notifier.dart';
import 'package:dharashiv_social_services/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';
import '../../../providers/theme_provider.dart';

class MenuDrawer extends StatefulWidget {
  final VoidCallback? onThemeToggle;

  const MenuDrawer({super.key, this.onThemeToggle});

  @override
  State<MenuDrawer> createState() => _MenuDrawerState();
}

class _MenuDrawerState extends State<MenuDrawer> {
  bool darkTheme = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider?>(context);

    return Drawer(
      width: 300,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerSection(auth),
            const SizedBox(height: 10),

            // ---------------- MENU ITEMS ----------------
            menuTile(Icons.person, "My Profile", () {
              Navigator.pushNamed(context, "/profile");
            }),
            menuTile(Icons.history, "Complaint History", () {
              Navigator.pushNamed(context, "/complaints/history");
            }),
            menuTile(Icons.calendar_month, "Booked Appointments", () {
              Navigator.pushNamed(context, "/appointments/history");
            }),
            menuTile(Icons.info, "Election Information", () {}),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(18),
              child: logoutButton(auth!),
            )
          ],
        ),
      ),
    );
  }

  // ---------------- MENU TILE HELPER ----------------
  Widget menuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      onTap: onTap,
    );
  }

  // ---------------- HEADER SECTION ----------------
  Widget headerSection(AuthProvider? auth) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              switchTheme(),
              const SizedBox(width: 10),
              languageSelector(),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: _resolveProfileImage(auth),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Hello,",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  Text(
                    _displayName(auth),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- THEME SWITCH BUTTON ----------------
  Widget switchTheme() {
    return GestureDetector(
      onTap: () {
        setState(() => darkTheme = !darkTheme);
        Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
      },
      child: Icon(
        darkTheme ? Icons.dark_mode : Icons.light_mode,
        color: Colors.white,
        size: 28,
      ),
    );
  }

  // ---------------- LANGUAGE DROPDOWN ----------------
  Widget languageSelector() {
    final langProvider = Provider.of<LanguageNotifier>(context);

    return DropdownButton<String>(
      value: langProvider.languageCode == "en" ? "English" : "Marathi",
      dropdownColor: Colors.white,
      underline: const SizedBox(),
      items: const [
        DropdownMenuItem(value: "English", child: Text("English")),
        DropdownMenuItem(value: "Marathi", child: Text("मराठी")),
      ],
      onChanged: (value) {
        if (value == "English") {
          langProvider.setLanguage("en");
        } else {
          langProvider.setLanguage("mr");
        }
      },
    );
  }

  // ---------------- LOGOUT BUTTON ----------------
  Widget logoutButton(AuthProvider auth) {
    return ElevatedButton(
      onPressed: () async {
        await auth.logout();
        navigatorKey.currentState!.pushNamedAndRemoveUntil(
          "/login",
          (route) => false,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 45),
      ),
      child: const Text("Logout"),
    );
  }

  // ---------------- HELPERS ----------------
  ImageProvider _resolveProfileImage(AuthProvider? auth) {
    try {
      final user = auth?.user;
      if (user != null) {
        final photoUrl = (user.photoUrl ?? user.photoURL ?? user.avatarUrl) as String?;
        if (photoUrl != null && photoUrl.isNotEmpty) {
          return NetworkImage(photoUrl);
        }
      }
    } catch (e) {}
    return const AssetImage("assets/default-user.jpg");
  }

  String _displayName(AuthProvider? auth) {
    try {
      final user = auth?.user;
      if (user != null) {
        final name = (user.displayName ?? user.name ?? user.fullName) as String?;
        if (name != null && name.isNotEmpty) return name;
      }
    } catch (e) {}
    return "User";
  }
}

// Optional extension to safely access user properties
extension on Map<String, dynamic> {
  get photoUrl => null;
  get photoURL => null;
  get avatarUrl => null;
  get displayName => null;
  get name => null;
  get fullName => null;
}
