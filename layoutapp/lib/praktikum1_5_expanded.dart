import 'package:flutter/material.dart';

class Praktikum15Expanded extends StatelessWidget {
  const Praktikum15Expanded({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('Praktikum 1.5 - Expanded'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul
            Text(
              'Belajar Expanded',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Widget Expanded digunakan untuk membagi ruang '
              'secara proporsional di dalam Row.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.blueGrey.shade700,
              ),
            ),

            const SizedBox(height: 24),

            // Area Expanded
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: buildBox(
                      color: const Color.fromARGB(255, 215, 7, 7),
                      label: 'Expanded 1',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: buildBox(
                      color: const Color.fromARGB(255, 6, 194, 16),
                      label: 'Expanded 2',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: buildBox(
                      color: const Color.fromARGB(255, 245, 233, 5),
                      label: 'Expanded 3',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Center(
              child: Text(
                'Ketiga container memiliki lebar yang sama',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blueGrey.shade600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBox({
    required Color color,
    required String label,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
