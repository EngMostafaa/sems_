class Plan {
  final String id;
  final String planName;
  final int totalQuota;
  final int durationDays;

  Plan({
    required this.id,
    required this.planName,
    required this.totalQuota,
    required this.durationDays,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'],
      planName: json['plan_name'],
      totalQuota: json['total_quota'],
      durationDays: json['duration_days'],
    );
  }
}
