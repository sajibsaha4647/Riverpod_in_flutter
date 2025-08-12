import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'app_config.dart';

final baseProvider = Provider<BaseHttpService>((ref) {
  String baseUrl = AppConfig.baseUrl; // Define the base URL
  // Create and return the BaseHttpService instance
  return BaseHttpService(baseUrl: baseUrl, timeout: Duration(seconds: 30));
});

class BaseHttpService {
  final String baseUrl;
  final Duration timeout;

  BaseHttpService({
    required this.baseUrl,
    this.timeout = const Duration(seconds: 30),
  });

  Future<http.Response> get(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = await _buildHeaders();
    _logRequest('GET', uri, headers);
    final response = await http.get(uri, headers: headers).timeout(timeout);
    _logResponse(response);
    return _handleResponse(response);
  }

  Future<http.Response> post(String path, dynamic body) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = await _buildHeaders();
    _logRequest('POST', uri, headers, body);
    final response = await http
        .post(uri, headers: headers, body: jsonEncode(body))
        .timeout(timeout);
    _logResponse(response);
    return _handleResponse(response);
  }

  /// 🔐 Add custom headers
  Future<Map<String, String>> _buildHeaders() async {
    //final token = await StorageService.read(StorageConstants.accessToken);
    return {
      'Content-Type': 'application/json',
      'X-Requested-With': 'XMLHttpRequest',
      //if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// 📋 Handle error logic
  http.Response _handleResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response;
    } else {
      _handleError(response);
      throw Exception("HTTP Error: ${response.statusCode}");
    }
  }

  /// 🚨 Handle server errors
  void _handleError(http.Response response) {
    debugPrint("❌ Server error: ${response.statusCode}");
    final body = jsonDecode(response.body);
    switch (response.statusCode) {
      case 400:
      case 422:
        //Helpers.toastError(body['message'] ?? "Validation Error");
        break;
      case 401:

        //Helpers.toastError("Unauthorized");
        break;
      case 404:
        // Helpers.toastError("Not Found");
        break;
      case 500:
        //Helpers.toast("Internal Server Error");
        break;
      default:
      //Helpers.toast("Something went wrong (${response.statusCode})");
    }
  }

  /// 🧾 Log requests
  void _logRequest(String method, Uri uri, Map<String, String> headers,
      [dynamic body]) {
    debugPrint('➡️ $method $uri');
    debugPrint('📝 Headers: $headers');
    if (body != null) debugPrint('📦 Body: $body');
  }

  /// 🧾 Log responses
  void _logResponse(http.Response response) {
    debugPrint('⬅️ Response: ${response.statusCode}');
    //debugPrint('📄 Body: ${response.body}');
  }
}
