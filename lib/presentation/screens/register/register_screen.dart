import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final secretQuestionController = TextEditingController();
  final secretAnswerController = TextEditingController();

  final Color primaryColor = const Color(0xFF3F51B5);

  void registerUser() {
    if (_formKey.currentState!.validate()) {
      final data = {
        "name": nameController.text,
        "phone": phoneController.text,
        "password": passwordController.text,
        "secretQuestion": secretQuestionController.text,
        "secretAnswer": secretAnswerController.text,
      };

      print("Register Data: $data");
    }
  }

  InputDecoration buildInputDecoration(
      IconData icon, String labelText, String hint) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: primaryColor.withOpacity(0.8)),
      labelText: labelText,
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 30),

                Icon(Icons.person_add_alt_1,
                    size: 80, color: primaryColor.withOpacity(0.8)),
                const SizedBox(height: 20),

                const Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Fill the details below",
                  style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 30),

                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12.withOpacity(0.06),
                        blurRadius: 12,
                        spreadRadius: 3,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Name
                        TextFormField(
                          controller: nameController,
                          decoration: buildInputDecoration(
                            Icons.person,
                            "Full Name",
                            "E.g. Amit Patil",
                          ),
                          validator: (v) =>
                              v!.isEmpty ? "Name cannot be empty" : null,
                        ),
                        const SizedBox(height: 20),

                        // Phone
                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: buildInputDecoration(
                            Icons.phone,
                            "Phone Number",
                            "9876543210",
                          ),
                          validator: (v) =>
                              v!.length != 10 ? "Enter valid 10-digit number" : null,
                        ),
                        const SizedBox(height: 20),

                        // Password
                        TextFormField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: buildInputDecoration(
                            Icons.lock,
                            "Password",
                            "Minimum 6 characters",
                          ),
                          validator: (v) => v!.length < 6
                              ? "Password must be at least 6 characters"
                              : null,
                        ),
                        const SizedBox(height: 20),

                        // Secret Question
                        TextFormField(
                          controller: secretQuestionController,
                          decoration: buildInputDecoration(
                            Icons.help_outline,
                            "Secret Question",
                            "E.g. What is your pet name?",
                          ),
                          validator: (v) =>
                              v!.isEmpty ? "Enter a secret question" : null,
                        ),
                        const SizedBox(height: 20),

                        // Secret Answer
                        TextFormField(
                          controller: secretAnswerController,
                          decoration: buildInputDecoration(
                            Icons.question_answer,
                            "Secret Answer",
                            "E.g. Tommy",
                          ),
                          validator: (v) =>
                              v!.isEmpty ? "Enter secret answer" : null,
                        ),
                        const SizedBox(height: 30),

                        // Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: registerUser,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Create Account",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
