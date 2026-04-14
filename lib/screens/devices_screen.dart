import 'package:flutter/material.dart';
import '../models/device.dart';
import '../services/device_service.dart';

class DevicesScreen extends StatefulWidget {
  final String token;
  const DevicesScreen({super.key, required this.token});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  late String token;
  List<Device> devices = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    token = widget.token;
    _loadDevices();
  }

  Future<void> _loadDevices() async {
    setState(() => isLoading = true);
    try {
      devices = await DeviceService.getDevices(token);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _deleteDevice(String deviceId) async {
    try {
      await DeviceService.deleteDevice(token: token, deviceId: deviceId);
      _loadDevices();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأجهزة')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadDevices,
              child: ListView.builder(
                itemCount: devices.length,
                itemBuilder: (context, index) {
                  final device = devices[index];
                  return ListTile(
                    title: Text(device.deviceName),
                    subtitle: Text('ID: ${device.deviceId}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteDevice(device.deviceId),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
