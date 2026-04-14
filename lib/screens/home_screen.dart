import 'package:flutter/material.dart';
import 'package:sems_/screens/consumption_screen.dart';
import '../services/plan_service.dart';
import '../models/subscription.dart';
import 'devices_screen.dart';
import 'plans_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  final String token;

  const HomeScreen({super.key, required this.username, required this.token});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Subscription?> subscriptionFuture;

  @override
  void initState() {
    super.initState();
    _loadSubscription();
  }

  void _loadSubscription() {
    subscriptionFuture = PlanService.getCurrentSubscription(widget.token);
  }

  Future<void> _refresh() async {
    setState(() {
      _loadSubscription();
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.deepOrangeAccent;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: FutureBuilder<Subscription?>(
              future: subscriptionFuture,
              builder: (context, snapshot) {
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      // ================= HEADER =================
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 25,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                "SEMS",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              widget.username,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ================= PACKAGE =================
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _buildSubscriptionCard(snapshot, primaryColor),
                      ),

                      const SizedBox(height: 25),

                      // ================= SERVICES =================
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "الخدمات",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),
                            GridView.count(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [
                                // 🔥 زر شراء باقة مضاف
                                _menuItem(
                                  primaryColor,
                                  Icons.shopping_cart,
                                  "شراء باقة",
                                  onTap: () async {
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            PlansScreen(token: widget.token),
                                      ),
                                    );

                                    if (result == true) {
                                      setState(() {
                                        _loadSubscription();
                                      });

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text("تم الاشتراك بنجاح"),
                                        ),
                                      );
                                    }
                                  },
                                ),

                                _menuItem(primaryColor, Icons.refresh, "تجديد"),

                                _menuItem(
                                  primaryColor,
                                  Icons.account_balance_wallet,
                                  "شحن رصيد",
                                ),

                                _menuItem(
                                  primaryColor,
                                  Icons.pie_chart,
                                  "سجل الاستهلاك",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ConsumptionScreen(
                                          token: widget.token,
                                        ),
                                      ),
                                    );
                                  },
                                ),

                                _menuItem(
                                  primaryColor,
                                  Icons.smart_toy,
                                  "المساعد الذكي",
                                ),

                                _menuItem(
                                  primaryColor,
                                  Icons.devices,
                                  "الأجهزة",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            DevicesScreen(token: widget.token),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        // ================= BOTTOM NAV =================
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 3,
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "حسابي",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_outlined),
              activeIcon: Icon(Icons.receipt),
              label: "الفواتير",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              activeIcon: Icon(Icons.message),
              label: "الرسائل",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          ],
        ),
      ),
    );
  }

  // ================= Subscription Card =================
  Widget _buildSubscriptionCard(
    AsyncSnapshot<Subscription?> snapshot,
    Color primaryColor,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || snapshot.data == null) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Center(child: Text("لا يوجد اشتراك نشط")),
      );
    }

    final sub = snapshot.data!;
    final used = sub.totalQuota - sub.remainingQuota;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            sub.planName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: sub.usedPercentage,
            minHeight: 12,
            color: primaryColor,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("$used KW مستخدم"),
              Text("${sub.totalQuota} KW إجمالي"),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "تاريخ الانتهاء: ${sub.endDate.toLocal().toString().split(' ')[0]}",
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  // ================= Menu Item =================
  Widget _menuItem(
    Color color,
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
