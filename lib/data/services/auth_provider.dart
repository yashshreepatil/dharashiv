import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool isLoading = false;
  String? token;
  Map<String, dynamic>? user;

  final String baseUrl = "http://localhost:4000"; // CHANGE THIS

  // ------------------------- LOGIN -------------------------
  Future<Map<String, dynamic>> login(String phone, String password) async {
    isLoading = true;
    notifyListeners();

    final response = await http.post(
      Uri.parse("$baseUrl/api/appUsers/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"phone": phone, "password": password}),
    );

    isLoading = false;
    notifyListeners();

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      token = data["token"];
      user = data["user"];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("userData", jsonEncode(user));

      return {"success": true};
    } else {
      return {"success": false, "message": "Invalid credentials"};
    }
  }

  // ------------------------- REGISTER -------------------------
  Future<Map<String, dynamic>> register(String name, String phone,
      String password, String question, String answer) async {
    isLoading = true;
    notifyListeners();

    final url = Uri.parse("$baseUrl/api/appUsers/register");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "phone": phone,
        "password": password,
        "secretQuestion": question,
        "secretAnswer": answer
      }),
    );

    isLoading = false;
    notifyListeners();

    if (response.statusCode == 201 || response.statusCode == 200) {
      return {"success": true, "message": "Registration successful"};
    } else {
      return {"success": false, "message": "Registration failed"};
    }
  }

  // ------------------- GET QUESTION -------------------
  Future<String?> getQuestion(String phone) async {
    final url = Uri.parse("$baseUrl/api/appUsers/forgot/question");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"phone": phone}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["question"];
    } else {
      return null;
    }
  }

// ------------------- RESET PASSWORD -------------------
  Future<bool> resetPassword(
      String phone, String answer, String newPass) async {
    final url = Uri.parse("$baseUrl/api/appUsers/forgot/reset");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "phone": phone,
        "answer": answer,
        "newPassword": newPass,
      }),
    );

    return response.statusCode == 200;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("userData");
    token = null;
    user = null;

    notifyListeners();
  }
}
