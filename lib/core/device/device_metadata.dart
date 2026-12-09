
class DeviceMetadata {
  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String platform;
  final String osVersion;
  final String appVersion;

  const DeviceMetadata({
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    required this.platform,
    required this.osVersion,
    required this.appVersion,
  });

  Map<String, dynamic> toJson() {
    return {
      'deviceId': deviceId,
      'deviceName': deviceName,
      'deviceType': deviceType,
      'platform': platform,
      'osVersion': osVersion,
      'appVersion': appVersion,
    };
  }
}
