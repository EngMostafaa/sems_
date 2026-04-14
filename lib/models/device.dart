class Device {
  final String id;
  final String deviceId;
  final String deviceName;
  final String userId;
  final bool isActive;
  final String lastSeen;
  final String createdAt;

  Device({
    required this.id,
    required this.deviceId,
    required this.deviceName,
    required this.userId,
    required this.isActive,
    required this.lastSeen,
    required this.createdAt,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      id: json['id'] ?? '',
      deviceId: json['device_id'] ?? '',
      deviceName: json['device_name'] ?? '',
      userId: json['user_id'] ?? '',
      isActive: json['is_active'] ?? false,
      lastSeen: json['last_seen'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
