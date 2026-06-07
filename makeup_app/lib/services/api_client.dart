import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

/// Optional REST client for the Node backend.
/// Auth and primary data use Firebase directly; keep this for admin/API tooling.
class ApiClient {
  static const String _tokenKey = 'auth_token';
  static final ApiClient instance = ApiClient._();
  ApiClient._();

  String? _token;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
  }

  String? get token => _token;

  Future<void> setToken(String? token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    if (token == null) {
      await prefs.remove(_tokenKey);
    } else {
      await prefs.setString(_tokenKey, token);
    }
  }

  Map<String, String> _headers({bool auth = false}) {
    final headers = {'Content-Type': 'application/json'};
    if (auth && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  Future<http.Response> get(String path, {bool auth = false}) {
    return http.get(
      Uri.parse('${ApiConfig.apiUrl}$path'),
      headers: _headers(auth: auth),
    );
  }

  Future<http.Response> post(
    String path,
    Map<String, dynamic> body, {
    bool auth = false,
  }) {
    return http.post(
      Uri.parse('${ApiConfig.apiUrl}$path'),
      headers: _headers(auth: auth),
      body: jsonEncode(body),
    );
  }

  Future<http.Response> put(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) {
    return http.put(
      Uri.parse('${ApiConfig.apiUrl}$path'),
      headers: _headers(auth: auth),
      body: jsonEncode(body),
    );
  }

  Map<String, dynamic> decodeBody(http.Response response) {
    if (response.body.isEmpty) return {};
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  void throwIfError(http.Response response) {
    if (response.statusCode >= 400) {
      final data = decodeBody(response);
      throw Exception(data['error'] ?? 'Request failed (${response.statusCode})');
    }
  }
}
