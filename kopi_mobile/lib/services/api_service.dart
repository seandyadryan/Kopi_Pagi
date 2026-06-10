import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/app_data.dart';

class ApiService {
  ApiService({
    this.baseUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://10.0.2.2:8000/api',
    ),
  });

  final String baseUrl;

  Future<AppData> fetchHome() async {
    final response = await http
        .get(Uri.parse('$baseUrl/mobile/home'))
        .timeout(const Duration(seconds: 8));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API returned ${response.statusCode}');
    }

    final payload = jsonDecode(response.body) as Map<String, dynamic>;
    return AppData.fromJson(payload['data'] as Map<String, dynamic>);
  }
}
