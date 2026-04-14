import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sems_/utils/constants.dart';
import '../models/device.dart';

class DeviceService {
  /// ===================== Get All Devices =====================
  static Future<List<Device>> getDevices(String? token) async {
    if (token == null || token.isEmpty) {
      throw Exception("التوكن مفقود، الرجاء تسجيل الدخول أولاً");
    }

    final response = await http.get(
      Uri.parse(ApiConstants.devices),
      headers: {
        'Authorization': 'Bearer $token', // لازم يكون "Bearer " + token
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List) {
        return data.map((e) => Device.fromJson(e)).toList();
      } else {
        throw Exception("تنسيق البيانات غير صحيح من السيرفر");
      }
    } else if (response.statusCode == 401) {
      throw Exception("غير مصرح – التوكن غير صالح أو مفقود");
    } else {
      throw Exception("فشل في جلب الأجهزة: ${response.statusCode}");
    }
  }

  /// ===================== Register a Device =====================
  static Future<Device> registerDevice({
    required String? token,
    required String deviceId,
    required String deviceName,
  }) async {
    if (token == null || token.isEmpty) {
      throw Exception("التوكن مفقود، الرجاء تسجيل الدخول أولاً");
    }

    final response = await http.post(
      Uri.parse(ApiConstants.devices),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'device_id': deviceId, 'device_name': deviceName}),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return Device.fromJson(data);
    } else if (response.statusCode == 401) {
      throw Exception("غير مصرح – التوكن غير صالح أو مفقود");
    } else {
      throw Exception("فشل في إضافة الجهاز: ${response.statusCode}");
    }
  }

  /// ===================== Delete a Device =====================
  static Future<void> deleteDevice({
    required String? token,
    required String deviceId,
  }) async {
    if (token == null || token.isEmpty) {
      throw Exception("التوكن مفقود، الرجاء تسجيل الدخول أولاً");
    }

    final response = await http.delete(
      Uri.parse('${ApiConstants.deleteDevice}/$deviceId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return;
    } else if (response.statusCode == 401) {
      throw Exception("غير مصرح – التوكن غير صالح أو مفقود");
    } else {
      throw Exception("فشل في حذف الجهاز: ${response.statusCode}");
    }
  }
}
