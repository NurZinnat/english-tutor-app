import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ЗАМЕНИТЕ НА IP ВАШЕГО КОМПЬЮТЕРА В СЕТИ
  static const String baseUrl = 'http://192.168.0.101:3000';
  
  // Проверка соединения с сервером
  static Future<Map<String, dynamic>> healthCheck() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/health'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  // Отправка эхо-запроса
  static Future<Map<String, dynamic>> sendEcho(String message) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/echo'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'text': message}),
      );
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}