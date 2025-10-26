# My Event Planner

Aplikasi Flutter untuk mencatat dan mengelola berbagai acara seperti seminar, ulang tahun, atau kegiatan kampus.

## 📱 Fitur Utama

### 1. Tampilan & Layout
- **Layout Widgets**: Menggunakan Container, Row, Column, GridView, dan Stack untuk menata elemen UI
- **Responsive Design**: Implementasi SafeArea dan Padding untuk tampilan yang rapi dan responsif
- **Event List**: Menampilkan daftar event menggunakan ListView.builder untuk performa optimal

### 2. Navigasi & TabView
- **Tab Navigation**: DefaultTabController dengan 3 tab utama:
  - 📋 **Daftar Event** - Menampilkan semua event yang telah dibuat
  - ➕ **Tambah Event** - Form untuk menambahkan event baru
  - 📸 **Media** - Galeri foto dan video event
- **Detail Navigation**: Navigator.push() untuk membuka halaman detail event

### 3. Input dan Picker
- **Form Input**: TextField untuk input data event
- **Date & Time**: DatePicker dan TimePicker untuk memilih tanggal dan waktu acara
- **Category Selection**: DropdownButton untuk memilih kategori event
- **User Feedback**: SnackBar atau Dialog untuk konfirmasi saat data disimpan

### 4. Penyimpanan Data
- **Temporary Storage**: List untuk menyimpan data sementara selama sesi aplikasi
- **Persistent Storage**: File I/O menggunakan path_provider dan dart:io untuk menyimpan data permanen

### 5. Media
- **Photo Capture**: Plugin camera untuk mengambil foto acara
- **Video Playback**: Video player untuk menampilkan video promosi (lokal atau dari URL)

### 6. Menu & Interaksi
- **Context Menu**: PopupMenuButton untuk opsi edit dan hapus event
- **Confirmation Dialog**: Dialog konfirmasi sebelum menghapus data
- **Smooth Transitions**: AnimatedSwitcher dan animasi transisi antar halaman

## 🛠️ Dependencies

Tambahkan dependencies berikut ke file `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  path_provider: ^2.1.1
  camera: ^0.10.5+5
  video_player: ^2.7.2
  intl: ^0.18.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
```

## 🏗️ Struktur Project

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── event.dart           # Model data Event
├── screens/
│   ├── home_screen.dart     # Halaman utama dengan TabView
│   ├── event_list_tab.dart  # Tab daftar event
│   ├── add_event_tab.dart   # Tab tambah event
│   ├── media_tab.dart       # Tab media
│   └── event_detail_screen.dart # Halaman detail event
├── widgets/
│   ├── event_card.dart      # Widget card untuk event
│   └── custom_dialog.dart   # Widget dialog custom
└── services/
    ├── file_service.dart    # Service untuk file I/O
    └── camera_service.dart  # Service untuk camera
```

## 📝 Model Data

### Event Model
```dart
class Event {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final TimeOfDay time;
  final String category;
  final List<String> photos;
  final String? videoUrl;
  
  // Constructor, toJson, fromJson methods
}
```

### Kategori Event
- 🎓 Seminar
- 🎂 Ulang Tahun
- 🏫 Kegiatan Kampus
- 🎉 Acara Umum
- 📚 Workshop
- 🏆 Kompetisi

## 🚀 Instalasi dan Setup

1. **Clone repository**
   ```bash
   git clone <repository-url>
   cd flutter_application_3
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup permissions (Android)**
   Tambahkan permissions di `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.CAMERA" />
   <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
   <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
   ```

4. **Setup permissions (iOS)**
   Tambahkan permissions di `ios/Runner/Info.plist`:
   ```xml
   <key>NSCameraUsageDescription</key>
   <string>App membutuhkan akses kamera untuk mengambil foto event</string>
   <key>NSPhotoLibraryUsageDescription</key>
   <string>App membutuhkan akses galeri untuk menyimpan foto event</string>
   ```

5. **Run aplikasi**
   ```bash
   flutter run
   ```

## 📱 Screenshots

*Screenshots akan ditambahkan setelah implementasi*

## 🔧 Cara Penggunaan

### Menambah Event Baru
1. Buka tab "Tambah Event"
2. Isi form dengan detail event:
   - Judul event
   - Deskripsi
   - Tanggal (gunakan DatePicker)
   - Waktu (gunakan TimePicker)
   - Kategori (gunakan DropdownButton)
3. Tambahkan foto menggunakan kamera (opsional)
4. Simpan event

### Melihat Daftar Event
1. Buka tab "Daftar Event"
2. Scroll melalui ListView untuk melihat semua event
3. Tap pada event untuk melihat detail
4. Gunakan PopupMenuButton untuk edit atau hapus

### Mengelola Media
1. Buka tab "Media"
2. Lihat galeri foto dari semua event
3. Putar video promosi jika tersedia

## 🤝 Contributing

1. Fork repository
2. Buat branch feature (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📄 License

Project ini menggunakan MIT License. Lihat file `LICENSE` untuk detail lengkap.

## 👥 Developer

Dikembangkan dengan ❤️ menggunakan Flutter

## 📞 Support

Jika ada pertanyaan atau masalah, silakan buat issue di repository ini.

---

**Happy Event Planning! 🎉**
# -STI202303622_EkoSatriyo_UTSMobPro
