import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sems_/utils/constants.dart';

class AuthService {
  static Future<String> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(ApiConstants.login); // /api/v1/auth/login

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['access_token'];
      if (token == null) throw Exception("التوكن غير موجود في الرد");
      return token;
    } else if (response.statusCode == 401) {
      throw Exception("فشل تسجيل الدخول: إيميل أو كلمة مرور غير صحيحة");
    } else {
      throw Exception(
        "فشل تسجيل الدخول: ${response.statusCode} ${response.body}",
      );
    }
  }
}
