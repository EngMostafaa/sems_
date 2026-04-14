import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/daily_consumption.dart';

class ConsumptionScreen extends StatefulWidget {
  final String token;

  const ConsumptionScreen({super.key, required this.token});

  @override
  State<ConsumptionScreen> createState() => _ConsumptionScreenState();
}

class _ConsumptionScreenState extends State<ConsumptionScreen> {
  late Future<double> summaryFuture;
  late Future<List<DailyConsumption>> dailyFuture;
  late Future<List<DailyConsumption>> monthlyFuture;

  @override
  void initState() {
    super.initState();
    summaryFuture = ApiService.getConsumptionSummary(widget.token);
    dailyFuture = ApiService.getDailyConsumption(widget.token);
    monthlyFuture = ApiService.getMonthlyConsumption(widget.token);
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.deepOrangeAccent;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("سجل الاستهلاك"),
          backgroundColor: primaryColor,
        ),
        backgroundColor: Colors.grey.shade100,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ================= Summary =================
              FutureBuilder<double>(
                future: summaryFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "إجمالي الاستهلاك الحالي",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "${snapshot.data!.toStringAsFixed(2)} KW",
                          style: TextStyle(
                            fontSize: 24,
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),

              // ================= Daily =================
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "استهلاك آخر 7 أيام",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),

              FutureBuilder<List<DailyConsumption>>(
                future: dailyFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final data = snapshot.data!;

                  return Column(
                    children: data.map((day) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          title: Text(day.date),
                          trailing: Text(
                            "${day.value.toStringAsFixed(2)} KW",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 25),

              // ================= Monthly =================
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "استهلاك آخر 6 أشهر",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),

              FutureBuilder<List<DailyConsumption>>(
                future: monthlyFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final data = snapshot.data!;

                  return Column(
                    children: data.map((month) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          title: Text(month.date),
                          trailing: Text(
                            "${month.value.toStringAsFixed(2)} KW",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
