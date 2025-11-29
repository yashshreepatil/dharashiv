import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';

class MenuDrawer extends StatefulWidget {
  const MenuDrawer({super.key}); // ✅ FIXED: key parameter added

  @override
  State<MenuDrawer> createState() => _MenuDrawerState();
}

class _MenuDrawerState extends State<MenuDrawer> {
  bool darkTheme = false;
  String selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Drawer(
      width: 300,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerSection(),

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

  // -----------------------------------------
  // HEADER SECTION
  // -----------------------------------------
  Widget headerSection() {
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
          const SizedBox(height: 10),
          const CircleAvatar(radius: 25, backgroundColor: Colors.white),
          const SizedBox(height: 10),
          const Text(
            "Hello, User",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------
  // THEME SWITCH
  // -----------------------------------------
  Widget switchTheme() {
    return Row(
      children: [
        const Icon(Icons.wb_sunny, color: Colors.white),

        // ⚠️ activeColor deprecated → use activeThumbColor
        Switch(
          value: darkTheme,
          activeThumbColor: Colors.white, // ✅ FIXED
          onChanged: (v) {
            setState(() => darkTheme = v);
          },
        ),
      ],
    );
  }

  // -----------------------------------------
  // LANGUAGE DROPDOWN
  // -----------------------------------------
  Widget languageSelector() {
    return DropdownButton<String>(
      value: selectedLanguage,
      dropdownColor: Colors.white,
      items: const [
        DropdownMenuItem(value: "English", child: Text("English")),
        DropdownMenuItem(value: "Marathi", child: Text("Marathi")),
      ],
      onChanged: (v) {
        setState(() => selectedLanguage = v!);
      },
    );
  }

  // -----------------------------------------
  // MENU TILE
  // -----------------------------------------
  Widget menuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      onTap: onTap,
    );
  }

  // -----------------------------------------
  // LOGOUT BUTTON
  // -----------------------------------------
  Widget logoutButton(AuthProvider auth) {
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
          await auth.logout(); // ✅ FIXED — method exists now

          if (!mounted) return;

          // Navigate to login after clearing token
          Navigator.pushNamedAndRemoveUntil(
            context,
            "/login",
            (route) => false,
          );
        },
        child: const Text("Logout",
            style: TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}
