import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang LensaKu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 40,
                child: Icon(Icons.camera_alt, size: 40),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'LensaKu v1.0.0',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Manajemen Inventaris & Peminjaman Gear Fotografi',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const Divider(height: 32),
            const Text(
              'Tentang Aplikasi',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'LensaKu membantu mencatat inventaris peralatan fotografi '
              'dan videografi (kamera, lensa, tripod, baterai, SD card) '
              'serta memantau status peminjamannya secara lokal dengan SQLite.',
            ),
            const SizedBox(height: 20),
            const Text(
              'Pengembang',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.person),
              title: Text('Faqih Fajarekin'),
              subtitle: Text('NIM: 701240010 • Kelas SI 5A\nUIN Sulthan Thaha Saifuddin Jambi'),
            ),
          ],
        ),
      ),
    );
  }
}
