import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      sendTimeout: Duration(seconds: 10),
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  // 🔹 Generic GET request
  Future<dynamic> get(String url) async {
    try {
      final response = await _dio.get(url);
      return response.data;
    } catch (e) {
      throw Exception("GET Error → $e");
    }
  }

  // 🔹 Generic POST request
  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    try {
      final response = await _dio.post(url, data: body);
      return response.data;
    } catch (e) {
      throw Exception("POST Error → $e");
    }
  }

  // 🔹 Generic PUT request
  Future<dynamic> put(String url, Map<String, dynamic> body) async {
    try {
      final response = await _dio.put(url, data: body);
      return response.data;
    } catch (e) {
      throw Exception("PUT Error → $e");
    }
  }

  // 🔹 Generic DELETE request
  Future<dynamic> delete(String url) async {
    try {
      final response = await _dio.delete(url);
      return response.data;
    } catch (e) {
      throw Exception("DELETE Error → $e");
    }
  }
}
