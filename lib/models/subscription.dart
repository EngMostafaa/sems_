class Subscription {
  final String id;
  final String planName;
  final int totalQuota;
  final int remainingQuota;
  final DateTime startDate;
  final DateTime endDate;

  Subscription({
    required this.id,
    required this.planName,
    required this.totalQuota,
    required this.remainingQuota,
    required this.startDate,
    required this.endDate,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'],
      planName: json['plan_name'],
      totalQuota: json['total_quota'],
      remainingQuota: json['remaining_quota'],
      startDate: DateTime.parse(json['start_date']),
      endDate: DateTime.parse(json['end_date']),
    );
  }

  double get usedPercentage => (totalQuota - remainingQuota) / totalQuota;

  int get usedQuota => totalQuota - remainingQuota;

  int get remainingDays => endDate.difference(DateTime.now()).inDays;
}
