// lib/widgets/app_drawer.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                const Icon(Icons.settings, size: 24),
                const SizedBox(width: 8),
                Text('설정', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 24),
            ListTile(title: const Text('프로필 설정'), onTap: () {}),
            ListTile(title: const Text('이용약관'), onTap: () {}),
            const Divider(),
            ListTile(title: const Text('홈으로'), onTap: () => context.go('/')),
          ],
        ),
      ),
    );
  }
}
