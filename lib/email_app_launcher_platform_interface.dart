import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'email_app_launcher_method_channel.dart';
import 'src/mail_app.dart';

abstract class EmailAppLauncherPlatform extends PlatformInterface {
  /// Constructs a EmailAppLauncherPlatform.
  EmailAppLauncherPlatform() : super(token: _token);

  static final Object _token = Object();

  static EmailAppLauncherPlatform _instance = MethodChannelEmailAppLauncher();

  /// The default instance of [EmailAppLauncherPlatform] to use.
  ///
  /// Defaults to [MethodChannelEmailAppLauncher].
  static EmailAppLauncherPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [EmailAppLauncherPlatform] when
  /// they register themselves.
  static set instance(EmailAppLauncherPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Returns the email clients installed on the device.
  Future<List<MailApp>> getMailApps() {
    throw UnimplementedError('getMailApps() has not been implemented.');
  }

  /// Opens the email client identified by [id].
  ///
  /// Returns `true` if the app could be opened.
  Future<bool> openMailApp(String id) {
    throw UnimplementedError('openMailApp() has not been implemented.');
  }
}
