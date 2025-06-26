import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final String baseUrl = 'http://192.168.158.229:8000/api';
  String? _token;

  Future<void> initToken() async {
    if (_token == null) {
      final prefs = await SharedPreferences.getInstance();
      _token = prefs.getString('auth_token');
    }
  }

  void setToken(String token) {
    _token = token;
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
    bool authRequired = true,
  }) async {
    if (authRequired) await initToken();

    final finalHeaders = {
      'Accept': 'application/json',
      if (authRequired && _token != null) 'Authorization': 'Bearer $_token',
      ...?headers,
    };

    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: finalHeaders,
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('فشل في جلب البيانات: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? headers,
    bool authRequired = true,
  }) async {
    if (authRequired) await initToken();

    final finalHeaders = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (authRequired && _token != null) 'Authorization': 'Bearer $_token',
      ...?headers,
    };

    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: finalHeaders,
      body: jsonEncode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      print('❌ POST Error: ${response.body}');
      throw Exception('فشل في الاتصال: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data, {
    bool authRequired = true,
  }) async {
    if (authRequired) await initToken();

    final finalHeaders = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (authRequired && _token != null) 'Authorization': 'Bearer $_token',
    };

    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: finalHeaders,
      body: jsonEncode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      print('❌ PUT Error: ${response.body}');
      throw Exception('فشل في التحديث: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, String>? headers,
    bool authRequired = true,
  }) async {
    if (authRequired) await initToken();

    final finalHeaders = {
      'Accept': 'application/json',
      if (authRequired && _token != null) 'Authorization': 'Bearer $_token',
      ...?headers,
    };

    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: finalHeaders,
    );

    if (response.statusCode == 200 || response.statusCode == 204) {
      return response.body.isNotEmpty ? json.decode(response.body) : {};
    } else {
      throw Exception('فشل في حذف العنصر: ${response.statusCode}');
    }
  }
}
