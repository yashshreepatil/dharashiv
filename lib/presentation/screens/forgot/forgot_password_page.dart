import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/services/auth_provider.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final phoneCtrl = TextEditingController();
  final answerCtrl = TextEditingController();
  final newPassCtrl = TextEditingController();

  String? question;
  bool showReset = false;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final screenH = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ------------------ ORANGE HEADER ------------------
            Container(
              height: screenH * 0.36,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF28A18), Color(0xFFD36E07)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/shivsena.png", height: 70),
                  const SizedBox(height: 10),
                  const Text(
                    "Dharashiv Lok Sabha",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

            // ------------------ WHITE BODY ------------------
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  // ------------ REDUCED WIDTH SECTION ------------
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 300, // 👈 Change width here (280/320)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 10),

                          // ----------------- PHONE -----------------
                          TextFormField(
                            controller: phoneCtrl,
                            keyboardType: TextInputType.phone,
                            decoration: inputStyle(
                                "Phone Number or Email", Icons.phone),
                          ),
                          const SizedBox(height: 16),

                          // -------------- GET QUESTION BUTTON --------------
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () async {
                                setState(() => loading = true);

                                final q = await auth
                                    .getQuestion(phoneCtrl.text.trim());

                                setState(() {
                                  loading = false;
                                  question = q;
                                  showReset = q != null;
                                });
                              },
                              style: buttonStyle(),
                              child: loading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white)
                                  : const Text("Get Secret Question"),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // ----------------- SECRET QUESTION -----------------
                          if (question != null)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Secret Question",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF6F6F6),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                        color: Colors.grey.shade300),
                                  ),
                                  child: Text(
                                    question!,
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                ),
                              ],
                            ),

                          const SizedBox(height: 18),

                          // ------------------ SECRET ANSWER ------------------
                          if (showReset)
                            TextFormField(
                              controller: answerCtrl,
                              decoration:
                                  inputStyle("Your Answer", Icons.help),
                            ),

                          const SizedBox(height: 18),

                          // ------------------ NEW PASSWORD ------------------
                          if (showReset)
                            TextFormField(
                              controller: newPassCtrl,
                              obscureText: true,
                              decoration:
                                  inputStyle("New Password", Icons.lock),
                            ),

                          const SizedBox(height: 22),

                          // ---------------- RESET BUTTON ----------------
                          if (showReset)
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async {
                                  setState(() => loading = true);

                                  final success =
                                      await auth.resetPassword(
                                    phoneCtrl.text.trim(),
                                    answerCtrl.text.trim(),
                                    newPassCtrl.text.trim(),
                                  );

                                  setState(() => loading = false);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(success
                                          ? "Password Reset Successful!"
                                          : "Incorrect Answer"),
                                    ),
                                  );

                                  if (success) Navigator.pop(context);
                                },
                                style: buttonStyle(),
                                child: loading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white)
                                    : const Text("Reset Password"),
                              ),
                            ),
                        ],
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

  // ------------------ INPUT FIELD STYLE ------------------
  InputDecoration inputStyle(String hint, IconData icon) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: Colors.deepOrange),
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF7F7F7),
      contentPadding:
          const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: const BorderSide(color: Colors.deepOrange, width: 1.4),
      ),
    );
  }

  // ------------------ BUTTON STYLE ------------------
  ButtonStyle buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.deepOrange,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      textStyle:
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }
}
