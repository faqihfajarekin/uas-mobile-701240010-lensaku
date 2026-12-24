import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/gear_model.dart';
import '../providers/gear_provider.dart';

class FormScreen extends StatefulWidget {
  final GearModel? gear; // null jika tambah baru, terisi jika edit

  const FormScreen({super.key, this.gear});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _borrowerController;
  late TextEditingController _dateController;

  String _category = 'Kamera';
  String _condition = 'Baik';
  String _status = 'Tersedia';

  final List<String> _categories = ['Kamera', 'Lensa', 'Aksesoris', 'Tripod', 'Audio'];
  final List<String> _conditions = ['Baik', 'Perlu Servis'];
  final List<String> _statuses = ['Tersedia', 'Dipinjam'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.gear?.name ?? '');
    _borrowerController = TextEditingController(text: widget.gear?.borrower ?? '');
    _dateController = TextEditingController(
      text: widget.gear?.date ?? _todayString(),
    );

    if (widget.gear != null) {
      _category = widget.gear!.category;
      _condition = widget.gear!.condition;
      _status = widget.gear!.status;
    }
  }

  String _todayString() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year}';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _borrowerController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<GearProvider>();
    final gearData = GearModel(
      id: widget.gear?.id,
      name: _nameController.text.trim(),
      category: _category,
      condition: _condition,
      status: _status,
      borrower: _status == 'Dipinjam' ? _borrowerController.text.trim() : '',
      date: _dateController.text.trim(),
    );

    if (widget.gear == null) {
      await provider.addGear(gearData);
    } else {
      await provider.updateGear(gearData);
    }

    if (mounted) {
      Navigator.pop(context, gearData);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.gear != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Data Gear' : 'Tambah Gear Baru'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Alat / Gear',
                hintText: 'Contoh: Sony A6000',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama alat tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
  initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: _categories
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => _category = value!),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
  initialValue: _condition,
              decoration: const InputDecoration(
                labelText: 'Kondisi',
                border: OutlineInputBorder(),
              ),
              items: _conditions
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => _condition = value!),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
  initialValue: _status,
              decoration: const InputDecoration(
                labelText: 'Status Peminjaman',
                border: OutlineInputBorder(),
              ),
              items: _statuses
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 14),
            if (_status == 'Dipinjam') ...[
              TextFormField(
                controller: _borrowerController,
                decoration: const InputDecoration(
                  labelText: 'Nama Peminjam',
                  hintText: 'Contoh: Gilang',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (_status == 'Dipinjam' && (value == null || value.trim().isEmpty)) {
                    return 'Nama peminjam wajib diisi jika status Dipinjam';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
            ],
            TextFormField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Catat / Pinjam',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Tanggal tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saveForm,
              icon: const Icon(Icons.save),
              label: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Gear'),
            ),
          ],
        ),
      ),
    );
  }
}