import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'email_app_launcher_platform_interface.dart';
import 'src/desktop_fallback_stub.dart'
    if (dart.library.io) 'src/desktop_fallback_io.dart' as desktop_fallback;
import 'src/mail_app.dart';

/// An implementation of [EmailAppLauncherPlatform] that uses method channels
/// on Android, iOS and macOS. Windows and Linux are unsupported (no way to
/// enumerate installed clients) and no-op instead of hitting the channel.
class MethodChannelEmailAppLauncher extends EmailAppLauncherPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('email_app_launcher');

  bool get _useDesktopFallback =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  @override
  Future<List<MailApp>> getMailApps() async {
    if (_useDesktopFallback) return desktop_fallback.getMailApps();
    final apps = await methodChannel.invokeListMethod<Map<Object?, Object?>>(
      'getMailApps',
    );
    return (apps ?? const []).map(MailApp.fromMap).toList();
  }

  @override
  Future<bool> openMailApp(String id) async {
    if (_useDesktopFallback) return desktop_fallback.openMailApp(id);
    final opened = await methodChannel.invokeMethod<bool>('openMailApp', {
      'id': id,
    });
    return opened ?? false;
  }
}
