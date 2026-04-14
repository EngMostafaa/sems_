import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sems_/utils/constants.dart';

import '../models/plan.dart';
import '../models/subscription.dart';

class PlanService {
  // ================= GET AVAILABLE PLANS =================
  static Future<List<Plan>> getAvailablePlans(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.availablePlans),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Plan.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الباقات");
    }
  }

  // ================= SUBSCRIBE =================
  static Future<void> subscribeToPlan(String token, String planId) async {
    final response = await http.post(
      Uri.parse(ApiConstants.subscribePlan),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"plan_id": planId}),
    );

    if (response.statusCode != 201) {
      throw Exception("فشل الاشتراك");
    }
  }

  // ================= CURRENT SUBSCRIPTION =================
  static Future<Subscription?> getCurrentSubscription(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.currentSubscription),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return Subscription.fromJson(jsonDecode(response.body));
    }

    return null;
  }
}
