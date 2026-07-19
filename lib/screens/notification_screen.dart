import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF8B5CF6),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF8FAFC),
              Color(0xFFE0F2FE),
              Color(0xFFEDE9FE),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            NotificationTile(
              icon: Icons.person,
              title: 'Welcome!',
              subtitle: 'Thanks for using our application.',
            ),
            SizedBox(height: 12),
            NotificationTile(
              icon: Icons.check_circle,
              title: 'Profile Updated',
              subtitle: 'Your profile information is up to date.',
            ),
            SizedBox(height: 12),
            NotificationTile(
              icon: Icons.security,
              title: 'Security Alert',
              subtitle: 'Your account is secure.',
            ),
            SizedBox(height: 12),
            NotificationTile(
              icon: Icons.new_releases,
              title: 'New Features',
              subtitle: 'Check out the latest updates in the app.',
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const NotificationTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF8B5CF6).withOpacity(0.15),
          child: Icon(
            icon,
            color: const Color(0xFF8B5CF6),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}