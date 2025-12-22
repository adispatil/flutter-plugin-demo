
import 'pmfdemo_platform_interface.dart';

class Pmfdemo {
  Future<String?> getPlatformVersion() {
    return PmfdemoPlatform.instance.getPlatformVersion();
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
    return PmfdemoPlatform.instance.showToast(
      message: message,
      duration: duration,
      type: type,
    );
  }
}
