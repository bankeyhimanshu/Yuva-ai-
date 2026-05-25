import 'package:flutter/material.dart';

class AptitudeTestScreen extends StatefulWidget {
  const AptitudeTestScreen({Key? key}) : super(key: key);

  @override
  State<AptitudeTestScreen> createState() => _AptitudeTestScreenState();
}

class _AptitudeTestScreenState extends State<AptitudeTestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aptitude Test'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Aptitude Test Screen'),
          ],
        ),
      ),
    );
  }
}
