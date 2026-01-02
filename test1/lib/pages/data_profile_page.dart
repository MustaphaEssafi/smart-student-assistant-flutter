import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/app_drawer.dart';

class DataProfilePage extends StatefulWidget {
  const DataProfilePage({super.key});

  @override
  State<DataProfilePage> createState() => _DataProfilePageState();
}

class _DataProfilePageState extends State<DataProfilePage> {
  String? name;
  String? email;
  String? phone;
  String? pin;
  String? state;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name');
      email = prefs.getString('email');
      phone = prefs.getString('phone');
      pin = prefs.getString('pin');
      state = prefs.getString('state');
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mes Informations',
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        backgroundColor: theme.colorScheme.primary,
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: name == null
            ? Center(
          child: Text(
            "Aucune donnée enregistrée.",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.error,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
            : ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage:
                const AssetImage('assets/images/avatar.jpg'),
                backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                name ?? '',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 30),


            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: theme.colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(theme, Icons.email, "Email", email),
                    _buildInfoRow(theme, Icons.phone, "Téléphone", phone),
                    _buildInfoRow(theme, Icons.location_pin, "Code Postal", pin),
                    _buildInfoRow(theme, Icons.map, "État", state),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),


            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.refresh),
                label: const Text("Actualiser les données"),
                onPressed: _loadProfileData,
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildInfoRow(
      ThemeData theme, IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "$label : ${value ?? '---'}",
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onBackground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
