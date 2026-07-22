import 'package:flutter_test/flutter_test.dart';
import 'package:email_app_launcher/email_app_launcher.dart';
import 'package:email_app_launcher/email_app_launcher_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'package:email_app_launcher_example/main.dart';

class _FakePlatform
    with MockPlatformInterfaceMixin
    implements EmailAppLauncherPlatform {
  @override
  Future<List<MailApp>> getMailApps() async => const [
    MailApp(name: 'Gmail', id: 'com.google.android.gm'),
  ];

  @override
  Future<bool> openMailApp(String id) async => true;
}

void main() {
  testWidgets('lists mail apps', (WidgetTester tester) async {
    EmailAppLauncherPlatform.instance = _FakePlatform();

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Gmail'), findsOneWidget);
  });
}
