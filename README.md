# LensaKu — Aplikasi Inventaris & Peminjaman Gear Kamera

![Versi](https://img.shields.io/badge/versi-1.0.0-blue)
![Framework](https://img.shields.io/badge/Flutter-Stable-02569B?logo=flutter&logoColor=white)
![Database](https://img.shields.io/badge/Database-SQLite-003B57?logo=sqlite&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white)

**LensaKu** adalah aplikasi mobile berbasis Flutter untuk mencatat, mengelola, dan memantau status ketersediaan maupun peminjaman perlengkapan kamera (seperti *body*, lensa, dan aksesori fotografi) secara offline menggunakan database lokal **SQLite**. Aplikasi ini dibuat untuk memenuhi Ujian Akhir Semester (UAS) mata kuliah **Pemrograman Mobile**.

---

## Identitas Pengembang

| Keterangan | Detail |
| :--- | :--- |
| **Nama** | Faqih Fajarekin |
| **NIM** | 701240010 |
| **Kelas** | 5A — Sistem Informasi |
| **Institusi** | UIN Sulthan Thaha Saifuddin Jambi |
| **Mata Kuliah** | Pemrograman Mobile (UAS) |

---

## Unduh Aplikasi & Video Demo

* **[Download LensaKu v1.0.0 (APK)](https://github.com/faqihfajarekin/uas-mobile-701240010-lensaku/releases/tag/v1.0.0)** (`LensaKu_701240010_v1.0.0.apk`, ±46,4 MB)
* **[Tonton Video Demo & Penjelasan Kode (Google Drive)](https://drive.google.com/drive/folders/1QoE2yYqqifpM1keQghbS6iHg9WXLKdVM)**
* **Build System:** Otomatis menggunakan **GitHub Actions** (`.github/workflows/build_apk.yml`)

---

## Fitur Utama

* **Tambah Gear (Create):** Menambahkan data perlengkapan kamera baru dengan validasi form agar data wajib tidak kosong.
* **Daftar Gear (Read):** Menampilkan seluruh daftar inventaris kamera secara rapi dan persisten menggunakan penyimpanan lokal SQLite.
* **Filter Status:** Memilah daftar gear berdasarkan status **`Semua`**, **`Tersedia`**, dan **`Dipinjam`**.
* **Ubah Data (Update):** Memperbarui detail maupun status ketersediaan/peminjaman gear kamera.
* **Hapus Data (Delete):** Menghapus data inventaris dilengkapi dialog konfirmasi untuk mencegah penghapusan tidak sengaja.
* **Halaman Tentang Aplikasi:** Menampilkan informasi versi aplikasi dan identitas pengembang.

---

## Screenshot Aplikasi

| Screenshot 1 | Screenshot 2 | Screenshot 3 |
| :---: | :---: | :---: |
| ![SS 1](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.58.jpeg) | ![SS 2](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.58%20(1).jpeg) | ![SS 3](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.58%20(2).jpeg) |

| Screenshot 4 | Screenshot 5 | Screenshot 6 |
| :---: | :---: | :---: |
| ![SS 4](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.59.jpeg) | ![SS 5](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.59%20(1).jpeg) | ![SS 6](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.31.59%20(2).jpeg) |

| Screenshot 7 |
| :---: |
| ![SS 7](screenshots/WhatsApp%20Image%202026-12-26%20at%2021.32.00.jpeg) |

---

## Teknologi yang Digunakan

* **Bahasa & Framework:** Dart & Flutter
* **Penyimpanan Lokal:** SQLite (`sqflite`)
* **State Management:** Provider
* **Build & CI/CD:** GitHub Actions (kompilasi APK release otomatis di cloud)
* **Version Control:** Git & GitHub
* **Editor:** Visual Studio Code

---

## Cara Menjalankan Proyek (Lokal)

1. **Clone repositori:**
   ```bash
   git clone [https://github.com/faqihfajarekin/uas-mobile-701240010-lensaku.git](https://github.com/faqihfajarekin/uas-mobile-701240010-lensaku.git)
   cd uas-mobile-701240010-lensaku
