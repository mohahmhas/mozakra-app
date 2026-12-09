
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:uuid/uuid.dart';

import '../storage/secure_storage_service.dart';
import 'device_info_service.dart';
import 'device_metadata.dart';

class DeviceInfoServiceImpl implements DeviceInfoService {
  final SecureStorageService secureStorage;

  final DeviceInfoPlugin deviceInfoPlugin;

  DeviceInfoServiceImpl({
    required this.secureStorage,
    DeviceInfoPlugin? deviceInfoPlugin,
  }) : deviceInfoPlugin = deviceInfoPlugin ?? DeviceInfoPlugin();


  @override
  Future<DeviceMetadata> getDeviceMetadata() async {
    final deviceId = await _getOrCreateDeviceId();

    final packageInfo = await PackageInfo.fromPlatform();//Error: Undefined name 'PackageInfo'.
// Try correcting the name to one that is defined, or defining the name.

    String deviceName = 'Unknown Device';
    String osVersion = Platform.operatingSystemVersion;
    String platform = Platform.operatingSystem;

    if (Platform.isAndroid) {
      final info = await deviceInfoPlugin.androidInfo;

      deviceName = '${info.manufacturer} ${info.model}';
      osVersion = info.version.release;
      platform = 'Android';
    } else if (Platform.isIOS) {
      final info = await deviceInfoPlugin.iosInfo;

      deviceName = info.name;
      osVersion = info.systemVersion;
      platform = 'iOS';
    }

    return DeviceMetadata(
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: 'mobile',
      platform: platform,
      osVersion: osVersion,
      appVersion: packageInfo.version,
    );
  }

  Future<String> _getOrCreateDeviceId() async {
    final existingId = await secureStorage.getDeviceId();

    if (existingId != null && existingId.isNotEmpty) {
      return existingId;
    }

    const uuid = Uuid();
    final newId = uuid.v4();

    await secureStorage.saveDeviceId(newId);

    return newId;
  }
}
