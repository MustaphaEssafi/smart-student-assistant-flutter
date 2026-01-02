import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // 🔹 Controllers لكل input
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final pinController = TextEditingController();
  final stateController = TextEditingController();

  Map<String, String> userData = {};

  Future<void> saveProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', nameController.text);
    await prefs.setString('email', emailController.text);
    await prefs.setString('phone', phoneController.text);
    await prefs.setString('pin', pinController.text);
    await prefs.setString('state', stateController.text);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Données enregistrées avec succès!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: theme.textTheme.titleLarge
              ?.copyWith(color: theme.colorScheme.onPrimary),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
      ),
      drawer: const AppDrawer(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // صورة البروفايل + زر الكاميرا
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 4, right: 4),
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.white),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Feature not implemented yet."),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Personal Information',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 15),

            _buildTextField('Name', nameController),
            _buildTextField('Email ID', emailController),
            _buildTextField('Mobile', phoneController),

            Row(
              children: [
                Expanded(child: _buildTextField('Pin Code', pinController)),
                const SizedBox(width: 10),
                Expanded(child: _buildTextField('State', stateController)),
              ],
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () async {
                    setState(() {
                      userData = {
                        'Name': nameController.text,
                        'Email': emailController.text,
                        'Phone': phoneController.text,
                        'Pin Code': pinController.text,
                        'State': stateController.text,
                      };
                    });

                    await saveProfileData();
                    print("Données sauvegardées:");
                    print(userData);
                  },
                ),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  icon: const Icon(Icons.cancel, color: Colors.white),
                  label: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    nameController.clear();
                    emailController.clear();
                    phoneController.clear();
                    pinController.clear();
                    stateController.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Cancelled")),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          border: const UnderlineInputBorder(),
        ),
      ),
    );
  }
}
