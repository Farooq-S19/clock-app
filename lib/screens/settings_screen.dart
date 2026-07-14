import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/common/app_scaffold.dart';
import '../widgets/common/page_title.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return AppScaffold(
          child: ListView(
            children: [
              const PageTitle(title: "Settings"),

              const SizedBox(height: 24),

              Text(
                "Appearance",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 12),

              Card(
                elevation: 0,
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.dark_mode),
                      title: const Text("Dark Theme"),
                      value: provider.themeMode == ThemeMode.dark,
                      onChanged: (value) {
                        provider.setTheme(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                "About",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 12),

              Card(
                elevation: 0,
                child: Column(
                  children: const [

                    ListTile(
                      leading: Icon(Icons.schedule),
                      title: Text("Clock App"),
                      subtitle: Text("Minimal Material 3 Clock"),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.code),
                      title: Text("Developer"),
                      subtitle: Text("Shaik Farooq"),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.tag),
                      title: Text("Version"),
                      trailing: Text("1.0.0"),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.flutter_dash),
                      title: Text("Built with Flutter"),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.favorite_outline),
                      title: Text("Material 3 Design"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }
}