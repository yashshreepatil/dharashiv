import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';
//import '../../../presentation/screens/register/register_screen.dart';
import '../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final screenH = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.orange, // fixes gap issue
      body: SafeArea(
        child: Column(
          children: [
            // ---------------- TOP ORANGE SECTION ----------------
            SizedBox(
              height: screenH * 0.40,
              width: double.infinity,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFF28A18), Color(0xFFD36E07)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/shivsena.png',
                        height: 70, fit: BoxFit.contain),
                    const SizedBox(height: 10),
                    const Text(
                      'Dharashiv Lok Sabha',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),

            // ---------------- WHITE CARD SECTION ----------------
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -20),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 360, // compact center UI
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 18),

                            // ---------------- PHONE FIELD ----------------
                            TextFormField(
                              controller: phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.phone_android),
                                hintText: 'Phone Number',
                                hintStyle:
                                    const TextStyle(color: Colors.black54),
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 18, horizontal: 16),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide: const BorderSide(
                                      color: Color(0xFFe67917), width: 2.0),
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- PASSWORD FIELD ----------------
                            TextFormField(
                              controller: passCtrl,
                              obscureText: true,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                hintText: 'Password',
                                hintStyle:
                                    const TextStyle(color: Colors.black54),
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 18, horizontal: 16),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide: const BorderSide(
                                      color: Color(0xFFe67917), width: 2.0),
                                ),
                              ),
                            ),

                            const SizedBox(height: 22),

                            // ---------------- LOGIN BUTTON ----------------
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: auth.isLoading
                                    ? null
                                    : () async {
                                        final res = await auth.login(
                                            phoneCtrl.text.trim(),
                                            passCtrl.text.trim());
                                        if (!mounted) return;

                                        if (res['success'] == true) {
                                          Navigator.pushReplacementNamed(
                                              context, '/home');
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                                  content: Text(
                                                      res['message'] ??
                                                          'Login failed')));
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFe67917),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: auth.isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'LOGIN',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ---------------- REGISTER BUTTON ----------------
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed: () =>
                                    Navigator.pushNamed(context, '/register'),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                      color: Color(0xFFe67917), width: 2),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: const Text(
                                  'REGISTER',
                                  style: TextStyle(color: Color(0xFFe67917)),
                                ),
                              ),
                            ),

                            const SizedBox(height: 18),

                            // ---------------- FORGOT + ADMIN ----------------
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () =>
                                      Navigator.pushNamed(context, '/forgot'),
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      color: Color(0xFFe67917),
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content:
                                                Text('Admin login clicked')));
                                  },
                                  child: const Row(
                                    children: [
                                      Icon(Icons.key, size: 18),
                                      SizedBox(width: 5),
                                      Text("Admin Login"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
