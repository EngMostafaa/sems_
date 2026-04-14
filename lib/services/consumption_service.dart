import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sems_/utils/constants.dart';
import '../models/daily_consumption.dart';

class ConsumptionService {
  // ================= DAILY =================
  static Future<List<DailyConsumption>> getDaily(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.dailyConsumption),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => DailyConsumption.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الاستهلاك اليومي");
    }
  }

  // ================= MONTHLY =================
  static Future<List<DailyConsumption>> getMonthly(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.monthlyConsumption),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => DailyConsumption.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الاستهلاك الشهري");
    }
  }

  // ================= SUMMARY =================
  static Future<double> getSummary(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.summaryConsumption),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as num).toDouble();
    } else {
      throw Exception("فشل تحميل الإجمالي");
    }
  }

  // ================= CREATE =================
  static Future<void> createConsumption({
    required String token,
    required String deviceId,
    required double value,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.createConsumption),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "device_id": deviceId,
        "consumption_value": value,
        "timestamp": DateTime.now().toIso8601String(),
      }),
    );

    if (response.statusCode != 201) {
      throw Exception("فشل تسجيل الاستهلاك");
    }
  }
}
