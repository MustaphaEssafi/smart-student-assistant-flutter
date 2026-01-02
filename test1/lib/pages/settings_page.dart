import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  String selectedLanguage = 'Français';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Paramètres",
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 🟢 Section Title
          Text(
            "Préférences Générales",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),

          // 🌙 Mode sombre
          SwitchListTile(
            activeColor: theme.colorScheme.primary,
            title: Text(
              "Mode sombre",
              style: theme.textTheme.bodyLarge,
            ),
            subtitle: Text(
              isDarkMode ? "Activé" : "Désactivé",
              style: theme.textTheme.bodyMedium,
            ),
            value: isDarkMode,
            onChanged: (value) {
              setState(() {
                isDarkMode = value;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isDarkMode
                        ? " Mode sombre activé"
                        : " Mode clair activé",
                  ),
                ),
              );
            },
          ),

          const Divider(),


          SwitchListTile(
            activeColor: theme.colorScheme.primary,
            title: Text(
              "Notifications",
              style: theme.textTheme.bodyLarge,
            ),
            subtitle: Text(
              notificationsEnabled
                  ? "Les notifications sont activées"
                  : "Les notifications sont désactivées",
              style: theme.textTheme.bodyMedium,
            ),
            value: notificationsEnabled,
            onChanged: (value) {
              setState(() {
                notificationsEnabled = value;
              });
            },
          ),

          const Divider(),


          ListTile(
            leading: Icon(Icons.language, color: theme.colorScheme.primary),
            title: Text(
              "Langue de l'application",
              style: theme.textTheme.bodyLarge,
            ),
            subtitle: Text(
              selectedLanguage,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.secondary,
              ),
            ),
            trailing: DropdownButton<String>(
              value: selectedLanguage,
              style: theme.textTheme.bodyMedium,
              items: const [
                DropdownMenuItem(
                  value: 'Français',
                  child: Text('Français'),
                ),
                DropdownMenuItem(
                  value: 'English',
                  child: Text('English'),
                ),
                DropdownMenuItem(
                  value: 'العربية',
                  child: Text('العربية'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
              },
            ),
          ),

          const SizedBox(height: 30),


          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onPrimary,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.restore),
              label: const Text("Réinitialiser"),
              onPressed: () {
                setState(() {
                  isDarkMode = false;
                  notificationsEnabled = true;
                  selectedLanguage = 'Français';
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Paramètres réinitialisés par défaut.")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
