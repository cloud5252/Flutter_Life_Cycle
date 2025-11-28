// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutterlifecycle/AppLifecycleService.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AppLifecycleService _lifecycleService = AppLifecycleService();

  @override
  void initState() {
    super.initState();

    // Agar is specific screen par kuch karna ho lifecycle changes par
    // Toh callbacks set karo (OPTIONAL)
    // Example: Video player screen ho toh
    // _lifecycleService.onAppPaused = _pauseVideo;
    // _lifecycleService.onAppResumed = _refreshScreen;
  }

  @override
  void dispose() {
    // Agar callbacks set kiye hain toh null kar do
    // _lifecycleService.onAppPaused = null;
    // _lifecycleService.onAppResumed = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Flutter Lifecycle Service Running',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            const Text(
              'Console mein logs dekho:',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• Home button press karo'),
                  Text('• App wapas kholo'),
                  Text('• Logs console mein dikhengi'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
