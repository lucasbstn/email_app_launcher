import 'package:flutter_web_plugins/flutter_web_plugins.dart';

import 'email_app_launcher_platform_interface.dart';
import 'src/mail_app.dart';

/// A web implementation of [EmailAppLauncherPlatform].
///
/// Browsers cannot enumerate installed applications or open a mail app
/// without composing a new message, so web is unsupported: no apps are
/// returned and nothing can be opened.
class EmailAppLauncherWeb extends EmailAppLauncherPlatform {
  /// Constructs a EmailAppLauncherWeb
  EmailAppLauncherWeb();

  static void registerWith(Registrar registrar) {
    EmailAppLauncherPlatform.instance = EmailAppLauncherWeb();
  }

  @override
  Future<List<MailApp>> getMailApps() async => const [];

  @override
  Future<bool> openMailApp(String id) async => false;
}
