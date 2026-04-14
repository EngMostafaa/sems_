class ApiConstants {
  static const String baseUrl = "http://20.20.20.101:8000/api/v1";
  // auth
  static const String register = "$baseUrl/auth/register";
  static const String login = "$baseUrl/auth/login";
  // devices
  static const String devices = "$baseUrl/devices";
  static const String deleteDevice = "$baseUrl/devices";

  static const String currentUser = "$baseUrl/users/me";
  // plans
  static const String availablePlans = "$baseUrl/plans/available";
  static const String subscribePlan = "$baseUrl/plans/subscribe";
  static const String currentSubscription = "$baseUrl/plans/subscription";

  // Consumption
  static const dailyConsumption = "$baseUrl/consumption/daily";
  static const monthlyConsumption = "$baseUrl/consumption/monthly";
  static const summaryConsumption = "$baseUrl/consumption/summary";
  static const createConsumption = "$baseUrl/consumption";
  static const perDeviceDaily = "$baseUrl/consumption/per-device-daily";
}
