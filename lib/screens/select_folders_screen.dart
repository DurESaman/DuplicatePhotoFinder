
import 'package:flutter/material.dart';
import 'scanning_screen.dart';

class SelectFoldersScreen extends StatefulWidget {
  const SelectFoldersScreen({super.key});

  @override
  State<SelectFoldersScreen> createState() => _SelectFoldersScreenState();
}

class _SelectFoldersScreenState extends State<SelectFoldersScreen> {
  final List<String> folders = [
    'Camera',
    'Screenshots',
    'WhatsApp Images',
    'Downloads',
    'Pictures',
  ];

  final List<int> photoCounts = [2341, 812, 1204, 96, 148];

  final Set<int> selectedFolders = {0, 1};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Folders')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose albums',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Select the folders you want to include in your scan.',
              style: TextStyle(fontSize: 17),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: folders.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: CheckboxListTile(
                      value: selectedFolders.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedFolders.add(index);
                          } else {
                            selectedFolders.remove(index);
                          }
                        });
                      },
                      secondary: const Icon(Icons.folder_outlined),
                      title: Text(
                        folders[index],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('${photoCounts[index]} illustrative photos'),
                      activeColor: const Color(0xFF555D96),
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
                onPressed: selectedFolders.isEmpty
                    ? null
                    : () {
                  final names = selectedFolders
                      .map((index) => folders[index])
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ScanningScreen(
                        selectedFolders: names,
                      ),
                    ),
                  );
                },
                child: const Text('Start Scan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
