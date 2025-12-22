import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'pmfdemo_method_channel.dart';

abstract class PmfdemoPlatform extends PlatformInterface {
  /// Constructs a PmfdemoPlatform.
  PmfdemoPlatform() : super(token: _token);

  static final Object _token = Object();

  static PmfdemoPlatform _instance = MethodChannelPmfdemo();

  /// The default instance of [PmfdemoPlatform] to use.
  ///
  /// Defaults to [MethodChannelPmfdemo].
  static PmfdemoPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PmfdemoPlatform] when
  /// they register themselves.
  static set instance(PmfdemoPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Shows a native Android toast message using the Toasty library.
  ///
  /// [message] - The message to display in the toast
  /// [duration] - Duration of the toast (0 = SHORT, 1 = LONG). Defaults to 0.
  /// [type] - Type of toast (normal, success, error, warning, info). Defaults to "normal".
  Future<void> showToast({
    required String message,
    int duration = 0,
    String type = 'normal',
  }) {
    throw UnimplementedError('showToast() has not been implemented.');
  }
}
