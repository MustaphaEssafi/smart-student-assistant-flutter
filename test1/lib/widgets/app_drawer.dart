import 'package:flutter/material.dart';
import 'package:test1/pages/ChatClient.dart';
import 'package:test1/pages/data_profile_page.dart';
import 'package:test1/pages/posts_page.dart';
import 'package:test1/pages/weather_page.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/settings_page.dart';
import '../pages/about_page.dart';
import '../pages/chat_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage('assets/images/avatar.jpg')
                ),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mustapha Essafi',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'mustapha@gmail.com',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onPrimary.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          _buildDrawerItem(
            context,
            icon: Icons.home,
            label: 'Accueil',
            page: const HomePage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.person,
            label: 'Profil',
            page: const ProfilePage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings,
            label: 'Paramètres',
            page: const SettingsPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.info,
            label: 'À propos',
            page: const AboutPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.storage,
            label: 'Mes données',
            page: const DataProfilePage(),
          ),

          const Divider(),
          _buildDrawerItem(
            context,
            icon: Icons.cloud,
            label: 'Meteo ',
            page: const WeatherPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.chat,
            label: 'Chatbot RAG',
            page: const ChatScreen(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.chat,
            label: 'ChatPage',
            page: const ChatPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.post_add,
            label: 'Post GitHub',
            page: const PostsPage(),
          ),
        ],
      ),
    );
  }


  Widget _buildDrawerItem(BuildContext context,
      {required IconData icon, required String label, required Widget page}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}
