import 'email_app_launcher_platform_interface.dart';
import 'src/mail_app.dart';

export 'src/mail_app.dart';

/// Lists installed email clients and opens them. Bring your own UI.
class EmailAppLauncher {
  const EmailAppLauncher._();

  /// Returns the email clients installed on the device.
  ///
  /// - Android: apps in the `APP_EMAIL` launcher category plus `mailto:`
  ///   handlers.
  /// - iOS: known email apps whose URL scheme responds to `canOpenURL` (the
  ///   host app must list the schemes in `LSApplicationQueriesSchemes`, see
  ///   README).
  /// - macOS: all registered `mailto:` handlers.
  /// - Web / Windows / Linux: unsupported, always returns an empty list.
  static Future<List<MailApp>> getMailApps() =>
      EmailAppLauncherPlatform.instance.getMailApps();

  /// Opens [app] (as returned by [getMailApps]).
  ///
  /// Returns `true` if the app could be opened.
  static Future<bool> openMailApp(MailApp app) =>
      EmailAppLauncherPlatform.instance.openMailApp(app.id);
}
