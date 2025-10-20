import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';

final gyroscopeProvider = StreamProvider<GyroscopeEvent>((_) {
  if (defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux) {
    return const Stream.empty();
  } else {
    try {
      return SensorsPlatform.instance.gyroscopeEvents;
    } catch (e) {
      // Handle case where device doesn't have gyroscope sensor
      return const Stream.empty();
    }
  }
});
