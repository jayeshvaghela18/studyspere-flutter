import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../ui/widgets/custom_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StudySphere Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authStateProvider.notifier).logout();
              // Navigation to login handled by main.dart stream listener
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Overview', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                CustomCard(
                  title: 'Study Notes',
                  subtitle: 'Access your materials',
                  icon: Icons.book,
                  onTap: () => Navigator.pushNamed(context, '/notes'),
                ),
                CustomCard(
                  title: 'Pomodoro Timer',
                  subtitle: 'Focus mode',
                  icon: Icons.timer,
                  onTap: () {
                    // Navigate to timer (future impl)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Timer feature coming soon!'),
                      ),
                    );
                  },
                ),
                CustomCard(
                  title: 'Upcoming Tasks',
                  subtitle: 'Stay organized',
                  icon: Icons.task_alt,
                  onTap: () {
                    // Navigate to tasks
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tasks feature coming soon!'),
                      ),
                    );
                  },
                ),
                CustomCard(
                  title: 'Profile',
                  subtitle: 'Your progress',
                  icon: Icons.person,
                  onTap: () => Navigator.pushNamed(context, '/profile'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Recent Activity',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            // Placeholder for recent activity list
            const Card(
              child: ListTile(
                leading: Icon(Icons.history),
                title: Text('Studied Flutter Basics'),
                subtitle: Text('25 mins ago'),
              ),
            ),
            const Card(
              child: ListTile(
                leading: Icon(Icons.note_add),
                title: Text('Added new note: API Design'),
                subtitle: Text('2 hours ago'),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add-note'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
