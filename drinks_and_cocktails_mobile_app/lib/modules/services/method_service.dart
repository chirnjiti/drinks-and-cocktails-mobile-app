import 'package:flutter/services.dart';

class BatteryService {
  // 1. Create MethodChannel
  static const MethodChannel _channel =
      MethodChannel('com.example/battery');

  // 2. Call native method
  static Future<int?> getBatteryLevel() async {
    try {
      final int? level =
          await _channel.invokeMethod<int>('getBatteryLevel');
      return level;
    } on PlatformException catch (e) {
      throw Exception(e.message);
    }
  }
}
