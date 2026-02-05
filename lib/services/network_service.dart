import 'dart:convert';

import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/core/api_response.dart';
import 'package:cl_alco_ticketing_mobile/providers/auth_provider.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NetworkService {
  // static const BASE_URL = '192.168.43.138';
  // static const BASE_URL = '192.168.1.26:8000';
  // static const BASE_URL = 'alco.cyberlabs.co.id'; // OLD
  static const BASE_URL = 'karangtaruna.alcomedia.id'; // Pastikan ini

  Future<String?> _getAuthToken() async {
    // Option 1: Using SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AuthProvider.tokenName);
  }

  Future<Map<String, String>> _buildHeaders({
    Map<String, String>? additionalHeaders,
  }) async {
    final headers = <String, String>{'Accept': 'application/json'};

    final token = await _getAuthToken();
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }

    return headers;
  }

  Future<ApiResponse<Map<String, dynamic>>> post(
      String endpoint,
      Map<String, dynamic> data,
      Map<String, dynamic> query,
      ) async {
    try {
      Uri url = Uri.https(
        BASE_URL,
        endpoint,
        query,
      );

      var response = await http.post(
        url,
        body: data,
        headers: await _buildHeaders(),
      );
      var body = jsonDecode(response.body);
      AppLogger.debug('POST', body);

      if (response.statusCode == 200) {
        return ApiResponse.success(body, statusCode: response.statusCode);
      } else {
        AppLogger.error(body['message'] ?? 'Unknown Error', {
          'url': url,
          'data': data,
          'response.body': body,
        });
        return ApiResponse.error(
          body['message'] ?? 'Unknown Error',
          statusCode: response.statusCode,
        );
      }
    } catch (e, stacktrace) {
      AppLogger.error('Post request failed', e, stacktrace);
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> get(String endpoint) async {
    try {
      Uri url = Uri.https(
        BASE_URL,
        endpoint,
      );

      var response = await http.get(
        url,
        headers: await _buildHeaders(),
      );
      var body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResponse.success(body, statusCode: response.statusCode);
      } else {
        AppLogger.error(body['message'] ?? 'Unknown Error', {
          'url': url,
          'response.body': body,
        });
        return ApiResponse.error(
          body['message'] ?? 'Unknown Error',
          statusCode: response.statusCode,
        );
      }
    } catch (e, stacktrace) {
      AppLogger.error('Get request failed', e, stacktrace);
      return ApiResponse.error(e.toString());
    }
  }
}