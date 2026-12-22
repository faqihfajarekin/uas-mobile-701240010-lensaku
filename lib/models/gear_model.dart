class GearModel {
  final int? id;
  final String name;
  final String category; // Kamera, Lensa, Aksesoris
  final String condition; // Baik, Perlu Servis
  final String status; // Tersedia, Dipinjam
  final String borrower; // Nama peminjam (kosong jika tersedia)
  final String date; // Tanggal pinjam/catat

  GearModel({
    this.id,
    required this.name,
    required this.category,
    required this.condition,
    required this.status,
    required this.borrower,
    required this.date,
  });

  // Mengubah objek Flutter ke Map (agar bisa disimpan ke SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'condition': condition,
      'status': status,
      'borrower': borrower,
      'date': date,
    };
  }

  // Mengubah Map dari SQLite kembali ke objek Flutter
  factory GearModel.fromMap(Map<String, dynamic> map) {
    return GearModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      category: map['category'] as String,
      condition: map['condition'] as String,
      status: map['status'] as String,
      borrower: map['borrower'] as String,
      date: map['date'] as String,
    );
  }
}
