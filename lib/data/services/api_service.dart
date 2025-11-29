import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://your-api-url.com/api",
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      sendTimeout: Duration(seconds: 10),
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  String? accessToken;
  String? refreshToken;

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Attach access token
        if (accessToken != null) {
          options.headers["Authorization"] = "Bearer $accessToken";
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        // If access token expired → call refresh API
        if (error.response?.statusCode == 401 &&
            refreshToken != null &&
            !error.requestOptions.path.contains("auth/refresh")) {
          
          final success = await _refreshAccessToken();

          if (success) {
            // Retry original request
            final newRequest = await _retry(error.requestOptions);
            return handler.resolve(newRequest);
          }
        }
        return handler.next(error);
      },
    ));
  }

  // ---------------------------------------------------------------------------
  // 🔄 Refresh Token API CALL
  // ---------------------------------------------------------------------------
  Future<bool> _refreshAccessToken() async {
    try {
      final response = await _dio.post(
        "/auth/refresh",
        data: {"refreshToken": refreshToken},
      );

      accessToken = response.data["accessToken"];
      refreshToken = response.data["refreshToken"];

      return true;
    } catch (e) {
      print("❌ Refresh token failed → logout user");
      accessToken = null;
      refreshToken = null;
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔁 Retry original request after token refresh
  // ---------------------------------------------------------------------------
  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final newOptions = Options(
      method: requestOptions.method,
      headers: {
        ...requestOptions.headers,
        "Authorization": "Bearer $accessToken",
      },
    );

    return _dio.request(
      requestOptions.path,
      options: newOptions,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
    );
  }

  // ---------------------------------------------------------------------------
  // 🌐 GET request
  // ---------------------------------------------------------------------------
  Future<dynamic> get(String url) async {
    try {
      final response = await _dio.get(url);
      return response.data;
    } catch (e) {
      throw Exception("GET Error → $e");
    }
  }

  // ---------------------------------------------------------------------------
  // 🌐 POST request
  // ---------------------------------------------------------------------------
  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    try {
      final response = await _dio.post(url, data: body);
      return response.data;
    } catch (e) {
      throw Exception("POST Error → $e");
    }
  }

  // ---------------------------------------------------------------------------
  // 🌐 PUT request
  // ---------------------------------------------------------------------------
  Future<dynamic> put(String url, Map<String, dynamic> body) async {
    try {
      final response = await _dio.put(url, data: body);
      return response.data;
    } catch (e) {
      throw Exception("PUT Error → $e");
    }
  }

  // ---------------------------------------------------------------------------
  // 🌐 DELETE request
  // ---------------------------------------------------------------------------
  Future<dynamic> delete(String url) async {
    try {
      final response = await _dio.delete(url);
      return response.data;
    } catch (e) {
      throw Exception("DELETE Error → $e");
    }
  }
}
