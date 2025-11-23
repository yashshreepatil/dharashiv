import 'package:flutter/material.dart';
import '../data/services/taluka_service.dart';
import '../data/models/taluka_model.dart';

class TalukaProvider with ChangeNotifier {
  final TalukaService _talukaService = TalukaService();

  List<TalukaModel> _talukas = [];
  List<TalukaModel> get talukas => _talukas;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadTalukas() async {
    _isLoading = true;
    notifyListeners();

    try {
      _talukas = await _talukaService.fetchTalukas();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
