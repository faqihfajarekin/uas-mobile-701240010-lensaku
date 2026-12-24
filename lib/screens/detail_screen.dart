import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/gear_model.dart';
import '../providers/gear_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatefulWidget {
  final GearModel gear;

  const DetailScreen({super.key, required this.gear});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late GearModel _currentGear;

  @override
  void initState() {
    super.initState();
    _currentGear = widget.gear;
  }

  Future<void> _confirmDelete() async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Data Gear'),
        content: Text('Yakin ingin menghapus "${_currentGear.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && _currentGear.id != null) {
      if (!mounted) return;
      await context.read<GearProvider>().deleteGear(_currentGear.id!);
      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  Future<void> _editGear() async {
    final updated = await Navigator.push<GearModel>(
      context,
      MaterialPageRoute(
        builder: (_) => FormScreen(gear: _currentGear),
      ),
    );
    if (updated != null && mounted) {
      setState(() => _currentGear = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isBorrowed = _currentGear.status == 'Dipinjam';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Gear'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Ubah Data',
            onPressed: _editGear,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            tooltip: 'Hapus Data',
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: isBorrowed
                          ? Colors.orange.shade100
                          : Colors.green.shade100,
                      child: Icon(
                        Icons.camera_enhance,
                        size: 28,
                        color: isBorrowed ? Colors.orange : Colors.green,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _currentGear.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Chip(
                            label: Text(_currentGear.status),
                            backgroundColor: isBorrowed
                                ? Colors.orange.shade100
                                : Colors.green.shade100,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 28),
                _infoRow('Kategori', _currentGear.category),
                _infoRow('Kondisi', _currentGear.condition),
                _infoRow(
                  'Peminjam',
                  isBorrowed && _currentGear.borrower.isNotEmpty
                      ? _currentGear.borrower
                      : '-',
                ),
                _infoRow('Tanggal Catat / Pinjam', _currentGear.date),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
