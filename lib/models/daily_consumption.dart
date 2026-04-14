class DailyConsumption {
  final String date;
  final double value;

  DailyConsumption({required this.date, required this.value});

  factory DailyConsumption.fromJson(Map<String, dynamic> json) {
    return DailyConsumption(
      date: json['date'],
      value: (json['value'] as num).toDouble(),
    );
  }
}
