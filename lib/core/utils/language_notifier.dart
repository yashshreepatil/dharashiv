import 'package:flutter/material.dart';

class LanguageNotifier extends ChangeNotifier {
  String _languageCode = "en"; // default language

  String get languageCode => _languageCode;

  void setLanguage(String code) {
    if (code == _languageCode) return;
    _languageCode = code;
    notifyListeners();
  }

  bool isEnglish() => _languageCode == "en";
  bool isMarathi() => _languageCode == "mr";
}
