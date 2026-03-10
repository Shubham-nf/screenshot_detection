import 'package:flutter/material.dart';
import 'package:screen_capture_event/screen_capture_event.dart';

class PrivateScreen extends StatefulWidget {
  const PrivateScreen({super.key});

  @override
  State<PrivateScreen> createState() => _PrivateScreenState();
}

class _PrivateScreenState extends State<PrivateScreen> {
  final ScreenCaptureEvent _screenCaptureEvent = ScreenCaptureEvent();

  @override
  void initState() {
    super.initState();
    _screenCaptureEvent.preventAndroidScreenShot(true);
  }

  @override
  void dispose() {
    _screenCaptureEvent.preventAndroidScreenShot(false);
    _screenCaptureEvent.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Private Screen'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Private Screen — screenshots disabled',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}
