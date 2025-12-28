import 'package:flutter/material.dart';

class Praktikum12Row extends StatelessWidget {
  const Praktikum12Row({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('Praktikum 1.2 - Row'),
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
              'Belajar Row',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Contoh penggunaan layout horizontal menggunakan widget Row.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.blueGrey.shade700,
              ),
            ),

            const SizedBox(height: 32),

            // Row utama
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                IconCard(
                  icon: Icons.home,
                  label: 'Home',
                ),
                IconCard(
                  icon: Icons.favorite,
                  label: 'Favorite',
                ),
                IconCard(
                  icon: Icons.settings,
                  label: 'Settings',
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Catatan
            Center(
              child: Text(
                'Icon disusun secara horizontal menggunakan Row',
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
}

// Widget card icon agar rapi & reusable
class IconCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconCard({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 36,
            color: Colors.blue.shade700,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.blueGrey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
