import 'package:flutter/material.dart';
import '../models/plan.dart';
import '../services/plan_service.dart';

class PlansScreen extends StatefulWidget {
  final String token;

  const PlansScreen({super.key, required this.token});

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  late Future<List<Plan>> plansFuture;

  @override
  void initState() {
    super.initState();
    plansFuture = PlanService.getAvailablePlans(widget.token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الباقات")),
      body: FutureBuilder<List<Plan>>(
        future: plansFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("لا توجد باقات متاحة"));
          }

          final plans = snapshot.data!;

          return ListView.builder(
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];

              return Card(
                margin: const EdgeInsets.all(12),
                child: ListTile(
                  title: Text(plan.planName),
                  subtitle: Text(
                    "${plan.totalQuota} KW - ${plan.durationDays} يوم",
                  ),
                  trailing: ElevatedButton(
                    onPressed: () async {
                      await PlanService.subscribeToPlan(widget.token, plan.id);

                      Navigator.pop(context, true);
                    },
                    child: const Text("اشترك"),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
