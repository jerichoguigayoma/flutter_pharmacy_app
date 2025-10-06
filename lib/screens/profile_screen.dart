import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Profile Screen'),
            ElevatedButton(
              onPressed: () {
                // Point 1,8: push() adds to stack (can pop back)
                Navigator.pushNamed(context, '/detail');
              },
              child: const Text('Push to Detail (Adds to Stack)'),
            ),
            ElevatedButton(
              onPressed: () {
                // Point 8: pushReplacement() replaces current (can't pop back to here)
                Navigator.pushReplacementNamed(context, '/detail');
              },
              child: const Text('PushReplacement to Detail (Replaces)'),
            ),
          ],
        ),
      ),
    );
  }
}
