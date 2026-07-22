import 'package:flutter_test/flutter_test.dart';
import 'package:email_app_launcher/email_app_launcher.dart';
import 'package:email_app_launcher/email_app_launcher_platform_interface.dart';
import 'package:email_app_launcher/email_app_launcher_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockEmailAppLauncherPlatform
    with MockPlatformInterfaceMixin
    implements EmailAppLauncherPlatform {
  String? openedId;

  @override
  Future<List<MailApp>> getMailApps() async => const [
    MailApp(name: 'Gmail', id: 'com.google.android.gm'),
    MailApp(name: 'Outlook', id: 'com.microsoft.office.outlook'),
  ];

  @override
  Future<bool> openMailApp(String id) async {
    openedId = id;
    return true;
  }
}

void main() {
  final EmailAppLauncherPlatform initialPlatform =
      EmailAppLauncherPlatform.instance;

  test('$MethodChannelEmailAppLauncher is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelEmailAppLauncher>());
  });

  test('getMailApps returns the platform list', () async {
    EmailAppLauncherPlatform.instance = MockEmailAppLauncherPlatform();

    final apps = await EmailAppLauncher.getMailApps();
    expect(apps, hasLength(2));
    expect(apps.first, const MailApp(name: 'Gmail', id: 'com.google.android.gm'));
  });

  test('openMailApp forwards the app id', () async {
    final fakePlatform = MockEmailAppLauncherPlatform();
    EmailAppLauncherPlatform.instance = fakePlatform;

    final opened = await EmailAppLauncher.openMailApp(
      const MailApp(name: 'Gmail', id: 'com.google.android.gm'),
    );
    expect(opened, isTrue);
    expect(fakePlatform.openedId, 'com.google.android.gm');
  });
}
