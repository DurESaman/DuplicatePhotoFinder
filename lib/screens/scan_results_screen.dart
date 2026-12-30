
import 'package:flutter/material.dart';
import '../services/photo_service.dart';
import '../models/photo_record.dart';

class ScanResultsScreen extends StatefulWidget {
  const ScanResultsScreen({super.key});

  @override
  State<ScanResultsScreen> createState() => _ScanResultsScreenState();
}

class _ScanResultsScreenState extends State<ScanResultsScreen> {
  String filter = 'All';
  final Set<String> selected = {'IMG_2041.jpg', 'Screenshot_0612'};

  List<PhotoRecord> get filteredRecords {
    if (filter == 'Exact') {
      return PhotoService.sampleRecords
          .where((item) => item.type == 'Exact Match')
          .toList();
    }

    if (filter == 'Similar') {
      return PhotoService.sampleRecords
          .where((item) => item.type == 'Similar')
          .toList();
    }

    return PhotoService.sampleRecords;
  }

  @override
  Widget build(BuildContext context) {
    final records = filteredRecords;

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Results')),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF354DF5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text(
                        '3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Sample Groups',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        '${PhotoService.totalSize.toStringAsFixed(1)} MB',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Sample Size',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _filterButton('All'),
                const SizedBox(width: 8),
                _filterButton('Exact'),
                const SizedBox(width: 8),
                _filterButton('Similar'),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${selected.where((name) => records.any((item) => item.name == name)).length} groups selected',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: records.length,
                itemBuilder: (context, index) {
                  final record = records[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: CheckboxListTile(
                      value: selected.contains(record.name),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selected.add(record.name);
                          } else {
                            selected.remove(record.name);
                          }
                        });
                      },
                      activeColor: const Color(0xFF555D96),
                      secondary: const Icon(
                        Icons.image,
                        color: Color(0xFF354DF5),
                        size: 30,
                      ),
                      title: Text(
                        record.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${record.type} • ${record.photoCount} photos • ${record.size} MB',
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF555D96),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${selected.length} sample groups selected for review',
                      ),
                    ),
                  );
                },
                child: const Text('Review Selected Groups'),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Illustrative results only. No files are deleted.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterButton(String value) {
    final active = filter == value;

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: active ? const Color(0xFFE5E3FA) : Colors.white,
        foregroundColor: Colors.black,
      ),
      onPressed: () {
        setState(() => filter = value);
      },
      child: Text(
        active ? '✓ $value' : value,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
