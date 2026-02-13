import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../utils/seeder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nix AI'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
            },
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.recycling,
              size: 100,
              color: Colors.green,
            ),
            const SizedBox(height: 24),
            Text(
              'Welcome to Nix AI!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            if (user != null) ...[
              Text(
                'Logged in as: ${user.email}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              if (user.displayName != null) ...[
                const SizedBox(height: 4),
                Text(
                  'Name: ${user.displayName}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
            const SizedBox(height: 48),
            const Text(
              'Your zero-waste digital agent is ready!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final seeder = DatabaseSeeder();
          await seeder.seedInitialData();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Seeding complete! Check Firestore Console.'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        tooltip: 'Seed Database',
        child: const Icon(Icons.cloud_upload),
      ),
    );
  }
}

