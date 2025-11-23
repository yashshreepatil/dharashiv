import 'package:dio/dio.dart';
import '../models/taluka_model.dart';

class TalukaService {
  final Dio _dio = Dio();

  // 🔹 Replace with your API URL
  final String _baseUrl = "https://your-api-url.com/api/talukas";

  Future<List<TalukaModel>> fetchTalukas() async {
    try {
      final response = await _dio.get(_baseUrl);

      if (response.statusCode == 200) {
        List data = response.data;

        return data.map((json) => TalukaModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load talukas");
      }
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}
