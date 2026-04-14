import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sems_/utils/constants.dart';
import '../models/device.dart';
import '../models/plan.dart';
import '../models/subscription.dart';
import '../models/daily_consumption.dart';

class ApiService {
  // ================= Register =================
  static Future<bool> register({
    required String email,
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.register),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "email": email,
        "username": username,
        "password": password,
      }),
    );

    if (response.statusCode == 201) {
      return true;
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? "فشل التسجيل");
    }
  }

  // ================= Login =================
  static Future<String> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.login),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['access_token'];
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? "فشل تسجيل الدخول");
    }
  }

  // ================= Get Devices =================
  static Future<List<Device>> getDevices(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.devices),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Device.fromJson(e)).toList();
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? "فشل تحميل الأجهزة");
    }
  }

  // ================= Add Device =================
  static Future<Device> addDevice({
    required String token,
    required String deviceId,
    required String deviceName,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.devices),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({"device_id": deviceId, "device_name": deviceName}),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return Device.fromJson(data);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? "فشل إضافة الجهاز");
    }
  }

  // ================= Delete Device =================
  static Future<void> deleteDevice({
    required String token,
    required String deviceId,
  }) async {
    final response = await http.delete(
      Uri.parse("${ApiConstants.deleteDevice}/$deviceId"),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode != 200) {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? "فشل حذف الجهاز");
    }
  }

  // =========================================================
  // ====================== PLANS ============================
  // =========================================================

  static Future<List<Plan>> getAvailablePlans(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.availablePlans),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Plan.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الباقات");
    }
  }

  static Future<void> subscribeToPlan({
    required String token,
    required String planId,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.subscribePlan),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({"plan_id": planId}),
    );

    if (response.statusCode != 201) {
      throw Exception("فشل الاشتراك في الباقة");
    }
  }

  static Future<Subscription?> getCurrentSubscription(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.currentSubscription),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return Subscription.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  // =========================================================
  // =================== CONSUMPTION =========================
  // =========================================================

  static Future<List<DailyConsumption>> getDailyConsumption(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(ApiConstants.dailyConsumption),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => DailyConsumption.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الاستهلاك اليومي");
    }
  }

  static Future<List<DailyConsumption>> getMonthlyConsumption(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(ApiConstants.monthlyConsumption),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => DailyConsumption.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الاستهلاك الشهري");
    }
  }

  static Future<double> getConsumptionSummary(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.summaryConsumption),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as num).toDouble();
    } else {
      throw Exception("فشل تحميل الإجمالي");
    }
  }

  static Future<void> createConsumption({
    required String token,
    required String deviceId,
    required double value,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.createConsumption),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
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
