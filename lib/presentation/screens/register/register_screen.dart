// lib/presentation/screens/register/register_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final secretQCtrl = TextEditingController();
  final secretAnsCtrl = TextEditingController();
  String? selectedQuestion;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final screenH = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.orange,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: screenH * 0.40,
              width: double.infinity,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFFF28A18), Color(0xFFD36E07)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Image.asset('assets/shivsena.png', height: 70, fit: BoxFit.contain),
                  const SizedBox(height: 10),
                  const Text('Dharashiv Lok Sabha', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
                ]),
              ),
            ),

            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28)),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 18),

                            // Full Name
                            TextFormField(
                              controller: nameCtrl,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.person),
                                hintText: 'Full Name',
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: Color(0xFFe67917), width: 2.0)),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Phone
                            TextFormField(
                              controller: phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.phone_android),
                                hintText: 'Phone Number',
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: Color(0xFFe67917), width: 2.0)),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Password
                            TextFormField(
                              controller: passCtrl,
                              obscureText: true,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                hintText: 'Password',
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: Color(0xFFe67917), width: 2.0)),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Secret Question
                            // Secret Question (Dropdown)


                            DropdownButtonFormField<String>(
                              value: selectedQuestion,
                              decoration: InputDecoration(
                                labelText: "Select Secret Question",
                                filled: true,
                                fillColor: Colors.grey.shade100,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              items: const [
                                DropdownMenuItem(
                                    value: "What is your pet name?",
                                    child: Text("What is your pet name?")
                                ),
                                DropdownMenuItem(
                                    value: "What is your birth place?",
                                    child: Text("What is your birth place?")
                                ),
                                DropdownMenuItem(
                                    value: "What is your favorite food?",
                                    child: Text("What is your favorite food?")
                                ),
                                DropdownMenuItem(
                                    value: "What is your school name?",
                                    child: Text("What is your school name?")
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedQuestion = value;
                                  secretQCtrl.text = value!; // Store the selected question
                                });
                              },
                            ),


                            // Secret Answer
                            TextFormField(
                              controller: secretAnsCtrl,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.key),
                                hintText: 'Secret Answer',
                                filled: true,
                                fillColor: const Color(0xFFF7F7F7),
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: Color(0xFFe67917), width: 2.0)),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // REGISTER button (calls register with secret fields)
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: auth.isLoading
                                    ? null
                                    : () async {
                                        final res = await auth.register(
                                          nameCtrl.text.trim(),
                                          phoneCtrl.text.trim(),
                                          passCtrl.text.trim(),
                                          secretQCtrl.text.trim(),
                                          secretAnsCtrl.text.trim(),
                                        );
                                        if (!mounted) return;
                                        if (res['success'] == true) {
                                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registered successfully'), backgroundColor: Colors.green));
                                          Navigator.pop(context);
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Registration failed')));
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFe67917),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                                ),
                                child: auth.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('REGISTER'),
                              ),
                            ),

                            const SizedBox(height: 12),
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
