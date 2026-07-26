import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: ListView(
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
    final theme = Theme.of(context);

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
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
      ),
    );
  }
}