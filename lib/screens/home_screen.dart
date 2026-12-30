
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'select_folders_screen.dart';
import 'scan_results_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().auth.currentUser;
    final name = user?.displayName ?? 'User';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Photo Finder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () async {
              await AuthService().logout();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, $name 👋',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Keep your gallery organized.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF354DF5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.storage, color: Colors.white, size: 30),
                  SizedBox(height: 20),
                  Text(
                    'Potential duplicate space',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '0 MB',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Run a scan to calculate',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            _homeTile(
              context,
              Icons.search,
              'Find duplicate photos',
              'Scan selected albums on your device',
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SelectFoldersScreen(),
                  ),
                );
              },
            ),
            _homeTile(
              context,
              Icons.history,
              'Scan History',
              'View previous scan records',
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ScanResultsScreen(),
                  ),
                );
              },
            ),
            _homeTile(
              context,
              Icons.settings,
              'Settings',
              'Manage app preferences',
                  () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings coming soon')),
                );
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Privacy',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text('Your photos stay on your device.'),
          ],
        ),
      ),
    );
  }

  Widget _homeTile(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE5E6FF),
          child: Icon(icon, color: const Color(0xFF354DF5)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
