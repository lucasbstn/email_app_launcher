import 'package:flutter/material.dart';
import 'package:email_app_launcher/email_app_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MailAppsPage());
  }
}

class MailAppsPage extends StatefulWidget {
  const MailAppsPage({super.key});

  @override
  State<MailAppsPage> createState() => _MailAppsPageState();
}

class _MailAppsPageState extends State<MailAppsPage> {
  late Future<List<MailApp>> _apps;

  @override
  void initState() {
    super.initState();
    _apps = EmailAppLauncher.getMailApps();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('email_app_launcher example')),
      body: FutureBuilder<List<MailApp>>(
        future: _apps,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final apps = snapshot.data!;
          if (apps.isEmpty) {
            return const Center(child: Text('No mail apps found'));
          }
          return ListView(
            children: [
              for (final app in apps)
                ListTile(
                  leading: const Icon(Icons.mail_outline),
                  title: Text(app.name),
                  subtitle: Text(app.id),
                  onTap: () async {
                    final opened = await EmailAppLauncher.openMailApp(app);
                    if (!opened && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not open ${app.name}')),
                      );
                    }
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
