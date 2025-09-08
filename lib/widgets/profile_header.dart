// lib/widgets/profile_header.dart
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('UserName', style: tt.titleLarge),
                const SizedBox(height: 8),
                Text('113,012', style: tt.headlineMedium),
                Text('받은 좋아요 수', style: tt.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
