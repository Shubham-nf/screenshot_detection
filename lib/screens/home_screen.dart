import 'package:flutter/material.dart';
import 'package:screen_capture_event/screen_capture_event.dart';

import 'private_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScreenCaptureEvent _screenCaptureEvent = ScreenCaptureEvent();
  String _message = 'No event detected yet';

  @override
  void initState() {
    super.initState();
    _screenCaptureEvent.addScreenShotListener((_) {
      if (mounted) {
        setState(() {
          _message = 'Screenshot detected';
        });
      }
    });
    _screenCaptureEvent.addScreenRecordListener((recorded) {
      if (mounted && recorded) {
        setState(() {
          _message = 'Screen recording detected';
        });
      }
    });
    _screenCaptureEvent.watch();
  }

  @override
  void dispose() {
    _screenCaptureEvent.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen Capture Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    _message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const PrivateScreen(),
                      ),
                    );
                  },
                  child: const Text('Go to Private Screen'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
