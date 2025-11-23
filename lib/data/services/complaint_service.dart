import 'package:dio/dio.dart';
import '../models/complaint_model.dart';

class ComplaintService {
  final Dio _dio = Dio();

  // 🔹 Replace with your backend API base URL
  final String _baseUrl = "https://your-api-url.com/api/complaints";

  // 👉 Fetch all complaints
  Future<List<ComplaintModel>> fetchComplaints() async {
    try {
      final response = await _dio.get(_baseUrl);

      if (response.statusCode == 200) {
        List data = response.data;
        return data.map((json) => ComplaintModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load complaints");
      }
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }

  // 👉 Add new complaint
  Future<bool> submitComplaint(ComplaintModel complaint) async {
    try {
      final response = await _dio.post(
        _baseUrl,
        data: complaint.toJson(),
      );

      return response.statusCode == 201;
    } catch (e) {
      throw Exception("Failed to submit complaint: $e");
    }
  }

  // 👉 Track complaint by ID
  Future<ComplaintModel?> trackComplaint(String complaintId) async {
    try {
      final response = await _dio.get("$_baseUrl/$complaintId");

      if (response.statusCode == 200) {
        return ComplaintModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Tracking error: $e");
    }
  }
}
