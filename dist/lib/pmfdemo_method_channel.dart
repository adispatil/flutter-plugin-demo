import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'pmfdemo_platform_interface.dart';

/// An implementation of [PmfdemoPlatform] that uses method channels.
class MethodChannelPmfdemo extends PmfdemoPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('pmfdemo');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<void> showToast({
    required String message,
    int duration = 0,
    String type = 'normal',
  }) async {
    await methodChannel.invokeMethod<void>(
      'showToast',
      <String, dynamic>{
        'message': message,
        'duration': duration,
        'type': type,
      },
    );
  }
}
