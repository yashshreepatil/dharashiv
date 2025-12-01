// lib/path/to/your/menu_drawer.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';
import '../../../providers/theme_provider.dart';

// Optional: import your ThemeProvider if you created it earlier
// import '../../../data/services/theme_provider.dart';

class MenuDrawer extends StatefulWidget {
  // onThemeToggle is optional — if provided it will be called
  // (recommended: pass a callback from main.dart to toggle ThemeMode).
  final VoidCallback? onThemeToggle;

  const MenuDrawer({super.key, this.onThemeToggle});

  @override
  State<MenuDrawer> createState() => _MenuDrawerState();
}

class _MenuDrawerState extends State<MenuDrawer> {
  // local state so the icon updates immediately in the drawer
  bool darkTheme = false;
  String selectedLanguage = "English";

  @override
  void initState() {
    super.initState();
    // If you later persist theme, you can read it here.
    // For now, default is false (light).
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
              child: logoutButton(auth),
            )
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // HEADER SECTION
  // ---------------------------------------------------------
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

          // Profile + Text side-by-side
          Row(
            children: [
              // Show user's real image if AuthProvider has one, else show asset default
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
                  // If auth has a displayName, show it; otherwise show "User"
                  Text(
                    _displayName(auth),
                    style: const TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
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

  // ---------------------------------------------------------
  // THEME SWITCH BUTTON
  // ---------------------------------------------------------
Widget switchTheme() {
  return GestureDetector(
    onTap: () {
      // Update icon instantly
      setState(() => darkTheme = !darkTheme);

      // Call ThemeProvider to toggle the real app theme
      Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
    },
    child: Icon(
      darkTheme ? Icons.dark_mode : Icons.light_mode,
      color: Colors.white,
      size: 28,
    ),
  );
}

  // ---------------------------------------------------------
  // LANGUAGE DROPDOWN
  // ---------------------------------------------------------
  Widget languageSelector() {
    return DropdownButton<String>(
      value: selectedLanguage,
      dropdownColor: Colors.white,
      underline: const SizedBox(),
      items: const [
        DropdownMenuItem(value: "English", child: Text("English")),
        DropdownMenuItem(value: "Marathi", child: Text("Marathi")),
      ],
      onChanged: (v) {
        setState(() => selectedLanguage = v!);
      },
    );
  }

  // ---------------------------------------------------------
  // MENU TILE
  // ---------------------------------------------------------
  Widget menuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      onTap: () {
        // Close drawer then navigate (nice UX)
        Navigator.pop(context);
        onTap();
      },
    );
  }

  // ---------------------------------------------------------
  // LOGOUT BUTTON
  // ---------------------------------------------------------
  Widget logoutButton(AuthProvider? auth) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: () async {
          if (auth != null) {
            await auth.logout();
          }

          if (!mounted) return;

          Navigator.pushNamedAndRemoveUntil(
            context,
            "/login",
            (route) => false,
          );
        },
        child: const Text(
          "Logout",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // Helpers: resolve avatar and name from AuthProvider (if available)
  // ---------------------------------------------------------
  ImageProvider _resolveProfileImage(AuthProvider? auth) {
    // 1) If your AuthProvider has a user object with photoUrl (string), use it:
    try {
      final user = auth?.user;
      if (user != null) {
        // try common property names safely
        final photoUrl = (user.photoUrl ?? user.photoURL ?? user.avatarUrl) as String?;
        if (photoUrl != null && photoUrl.isNotEmpty) {
          return NetworkImage(photoUrl);
        }
      }
    } catch (e) {
      // ignore - fallback to asset
    }

    // 2) Fallback to local asset default image (you must add this asset).
    return const AssetImage("assets/default-user.png");
  }

  String _displayName(AuthProvider? auth) {
    try {
      final user = auth?.user;
      if (user != null) {
        final name = (user.displayName ?? user.name ?? user.fullName) as String?;
        if (name != null && name.isNotEmpty) return name;
      }
    } catch (e) {
      // ignore
    }
    return "User";
  }
}
 ///sp aaplied the quick fixex for the future photo and display name. it will allow customizations in dp and username
extension on Map<String, dynamic> {
  get photoUrl => null;
  
  get photoURL => null;
  
  get avatarUrl => null;
  
  get displayName => null;
  
  get name => null;
  
  get fullName => null;
}
