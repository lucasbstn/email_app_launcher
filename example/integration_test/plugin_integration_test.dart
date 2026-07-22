// Integration tests run in a full Flutter application and can interact with
// the host side of the plugin implementation.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:email_app_launcher/email_app_launcher.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getMailApps returns without error', (WidgetTester tester) async {
    // What is installed depends on the host device; just assert the call
    // completes and returns a list.
    final apps = await EmailAppLauncher.getMailApps();
    expect(apps, isA<List<MailApp>>());
  });
}
