import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Detail Screen'),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Pop Back'),
            ),
          ],
        ),
      ),
    );
  }
}
