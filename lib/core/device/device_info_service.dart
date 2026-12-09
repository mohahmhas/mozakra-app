
import 'device_metadata.dart';

abstract interface class DeviceInfoService {
  Future<DeviceMetadata> getDeviceMetadata();
}
