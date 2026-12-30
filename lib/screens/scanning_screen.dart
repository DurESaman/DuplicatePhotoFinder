
import 'dart:async';
import 'package:flutter/material.dart';
import 'scan_results_screen.dart';

class ScanningScreen extends StatefulWidget {
  final List<String> selectedFolders;

  const ScanningScreen({
    super.key,
    required this.selectedFolders,
  });

  @override
  State<ScanningScreen> createState() => _ScanningScreenState();
}

class _ScanningScreenState extends State<ScanningScreen> {
  double progress = 0;
  Timer? timer;
  bool cancelled = false;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (progress >= 1) {
        timer.cancel();

        if (mounted && !cancelled) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const ScanResultsScreen(),
            ),
          );
        }
      } else {
        setState(() {
          progress += 0.01;
        });
      }
    });
  }

  void cancelScan() {
    cancelled = true;
    timer?.cancel();
    Navigator.pop(context);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanning')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.photo_library,
                color: Color(0xFF354DF5),
                size: 75,
              ),
              const SizedBox(height: 25),
              const Text(
                'Scanning Photos',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 150,
                width: 150,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 9,
                  color: const Color(0xFF555D96),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Selected folders: ${widget.selectedFolders.join(', ')}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 30),
              const Text(
                'Demonstration progress only. No files are being analyzed.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 25),
              OutlinedButton(
                onPressed: cancelScan,
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
