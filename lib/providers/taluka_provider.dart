import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../data/models/taluka_model.dart';

class TalukaProvider extends ChangeNotifier {
  List<TalukaModel> _talukas = [];
  bool _isLoading = false;

  List<TalukaModel> get talukas => _talukas;
  bool get isLoading => _isLoading;

  final String apiUrl = "http://localhost:4000/api/talukas/get-all";

  // -------------------------
  // FETCH TALUKA LIST
  // -------------------------
  Future<void> fetchTalukas() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final List list = jsonData["data"];

        _talukas = list.map((e) => TalukaModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load talukas");
      }
    } catch (e) {
      print("Error fetching talukas: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  // ------------------------------------
  // GET TALUKA BY ID  (if needed later)
  // ------------------------------------
  TalukaModel? getTalukaById(String id) {
    try {
      return _talukas.firstWhere((t) => t.talukaId == id);
    } catch (e) {
      return null;
    }
  }
}
