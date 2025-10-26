# 📱 Panduan Pengguna My Event Planner

## Daftar Isi
1. [Pengenalan](#pengenalan)
2. [Navigasi Utama](#navigasi-utama)
3. [Halaman-Halaman](#halaman-halaman)
4. [Popup dan Dialog](#popup-dan-dialog)
5. [Fitur-Fitur Utama](#fitur-fitur-utama)

---

## Pengenalan

**My Event Planner** adalah aplikasi untuk mencatat dan mengelola berbagai acara seperti seminar, ulang tahun, kegiatan kampus, atau event lainnya. Aplikasi ini memiliki fitur lengkap untuk manajemen event dengan antarmuka yang mudah digunakan.

### Teknologi yang Digunakan
- **Flutter** - Framework utama
- **Material 3** - Design system modern
- **Path Provider** - Penyimpanan file lokal
- **Image Picker** - Pengambilan foto dari kamera/galeri
- **UUID** - Generator ID unik untuk event
- **Intl** - Formatting tanggal dan waktu dalam Bahasa Indonesia

---

## Navigasi Utama

Aplikasi menggunakan **Bottom Navigation Bar** dengan 3 tab utama:

### 1. 📋 **Tab Daftar Event**
   - Menampilkan semua event yang telah dibuat
   - Fitur pencarian event
   - Filter berdasarkan kategori
   - Pull-to-refresh untuk memuat ulang data

### 2. ➕ **Tab Tambah Event**
   - Form untuk membuat event baru
   - Input lengkap: judul, deskripsi, tanggal, waktu, kategori, foto, video

### 3. 🎬 **Tab Media**
   - Galeri foto dari semua event
   - Daftar video yang telah ditambahkan
   - Tab terpisah untuk Foto dan Video

---

## Halaman-Halaman

### 1️⃣ Halaman Home / Daftar Event

**Lokasi:** Tab pertama di Bottom Navigation

**Elemen UI:**
- **AppBar:**
  - Judul: "My Event Planner"
  - Icon Home (🏠) - Kembali ke halaman utama
  - Icon Bantuan (❓) - Menampilkan dialog bantuan

- **Search Bar:**
  - Placeholder: "Cari event..."
  - Icon pencarian di kiri
  - Icon clear (X) untuk menghapus pencarian

- **Filter Kategori:**
  - Dropdown dengan pilihan: Semua, Seminar, Ulang Tahun, Kampus, Lainnya
  - Icon kategori dengan warna yang sesuai

- **Daftar Event (Event Cards):**
  - **Kartu Event** berisi:
    - Kategori dengan icon dan warna
    - Judul event (bold)
    - Tanggal dan waktu dengan icon
    - Deskripsi singkat (3 baris maksimal)
    - Menu titik tiga (⋮) dengan pilihan:
      - ✏️ Edit - Mengedit event
      - 🗑️ Hapus - Menghapus event (dengan konfirmasi)
  - Tap pada kartu → Buka halaman detail event

- **Empty State:**
  - Icon event kosong
  - Pesan: "Belum ada event" atau "Tidak ada event yang sesuai dengan filter"

- **Floating Action Button (FAB):**
  - Icon: + (Plus)
  - Warna: Primary color
  - Fungsi: Membuka halaman tambah event baru

**Fitur:**
- ✅ Pencarian real-time
- ✅ Filter berdasarkan kategori
- ✅ Pull-to-refresh
- ✅ Navigasi ke detail event
- ✅ Edit event langsung dari card
- ✅ Hapus event dengan konfirmasi

---

### 2️⃣ Halaman Tambah Event

**Lokasi:** Tab kedua di Bottom Navigation / Dibuka dari FAB di Halaman Daftar

**Elemen UI:**

1. **Field Judul Event** ⭐
   - Label: "Judul Event"
   - Hint: "Masukkan judul event"
   - Icon: 📄 Title
   - Validasi: Tidak boleh kosong
   - Wajib diisi

2. **Field Deskripsi** 📝
   - Label: "Deskripsi"
   - Hint: "Masukkan deskripsi event"
   - Icon: 📋 Description
   - Multiline: 3 baris
   - Validasi: Tidak boleh kosong
   - Wajib diisi

3. **Dropdown Kategori** 🏷️
   - Label: "Kategori"
   - Icon: 📁 Category
   - Pilihan:
     - 📚 Seminar
     - 🎂 Ulang Tahun
     - 🎓 Kampus
     - 📌 Lainnya
   - Default: Lainnya

4. **Date Picker (Tanggal)** 📅
   - Label: "Tanggal"
   - Icon: 📅 Calendar
   - Menampilkan tanggal terpilih (format: DD/MM/YYYY)
   - Tombol "Pilih" untuk membuka calendar picker
   - Range: 1 tahun ke belakang - 2 tahun ke depan

5. **Time Picker (Waktu)** ⏰
   - Label: "Waktu"
   - Icon: ⏰ Clock
   - Menampilkan waktu terpilih (format: HH:MM)
   - Tombol "Pilih" untuk membuka time picker

6. **Foto Event Card** 📸
   - Header: "Foto Event" dengan counter (contoh: "3 foto")
   - Icon: 🖼️ Photo Library
   - **Galeri Foto Horizontal:**
     - Thumbnail 100x100 px
     - Foto asli dari galeri/kamera
     - Tombol X merah di pojok kanan atas untuk hapus
     - Scroll horizontal untuk banyak foto
   - **Tombol "Tambah Foto":**
     - Icon: ➕ Add Photo
     - Membuka popup pilihan sumber foto

7. **Field URL Video** 🎥
   - Label: "URL Video (Opsional)"
   - Hint: "https://..."
   - Icon: 🎬 Video Library
   - Opsional (boleh kosong)

8. **Tombol Simpan Event** 💾
   - Warna: Primary color (biru)
   - Teks putih
   - Full width
   - State loading dengan spinner saat menyimpan
   - Teks berubah: "Menyimpan..." saat proses

9. **Tombol Batal & Bersihkan** (Hanya saat tambah baru)
   - **Tombol Batal (✕):**
     - OutlinedButton dengan icon close
     - Fungsi: Kembali tanpa menyimpan
     - Setengah lebar
   - **Tombol Bersihkan Form:**
     - TextButton
     - Fungsi: Reset semua field ke default
     - Setengah lebar

**Fitur:**
- ✅ Validasi form lengkap
- ✅ Upload foto dari kamera/galeri
- ✅ Preview foto real-time
- ✅ Hapus foto individual
- ✅ Auto-navigate ke tab Daftar setelah berhasil simpan
- ✅ Loading state saat menyimpan
- ✅ Notifikasi sukses/error

---

### 3️⃣ Halaman Detail Event

**Lokasi:** Dibuka dari tap pada Event Card di Daftar Event

**Elemen UI:**

- **AppBar:**
  - Judul: Nama event
  - Icon Kembali (←)
  - Icon Home (🏠)
  - Icon Bantuan (❓) dengan dialog spesifik untuk detail
  - Menu titik tiga (⋮) dengan pilihan:
    - ✏️ Edit - Membuka form edit
    - 📤 Bagikan - Share event (placeholder)
    - 🗑️ Hapus - Hapus event dengan konfirmasi

- **Header Card (Gradient):**
  - Background: Gradient primary color
  - Icon kategori besar (putih)
  - Nama kategori
  - Judul event (putih, bold, besar)

- **Info Section:**
  - **Tanggal & Waktu:**
    - Icon: 📅 Calendar
    - Format: "Senin, 15 Januari 2025"
    - Icon: ⏰ Clock
    - Format: "14:30"
  - **Kategori:**
    - Icon: 📁 Category
    - Nama kategori dengan emoji
  - **Status:**
    - Badge "Mendatang" (hijau) / "Selesai" (abu-abu)
    - Icon: ✓ Check

- **Deskripsi:**
  - Icon: 📋 Description
  - Teks deskripsi lengkap

- **Galeri Foto:**
  - Judul: "📷 Galeri Foto"
  - Grid 3 kolom
  - Foto-foto event
  - Tap untuk melihat lebih besar (placeholder)

- **Video URL:**
  - Icon: 🎬 Video
  - Link URL video
  - Tap untuk buka (placeholder)

- **Floating Action Buttons (FAB):**
  - Posisi: Kanan bawah
  - **2 FAB tersusun vertikal:**
    1. **FAB Hapus (Merah):**
       - Icon: 🗑️ Delete
       - Label: "Hapus"
       - Fungsi: Hapus event dengan konfirmasi
    2. **FAB Edit (Biru):**
       - Icon: ✏️ Edit
       - Label: "Edit"
       - Fungsi: Buka form edit event

**Fitur:**
- ✅ Tampilan detail lengkap
- ✅ Edit event langsung
- ✅ Hapus event dengan konfirmasi
- ✅ Share event (placeholder)
- ✅ Navigasi kembali otomatis setelah hapus

---

### 4️⃣ Halaman Edit Event

**Lokasi:** Dibuka dari menu Edit di Detail Event atau Event Card

**Elemen UI:**
- Sama persis dengan Halaman Tambah Event
- **Perbedaan:**
  - AppBar muncul dengan judul "Edit Event"
  - Icon Save (💾) di AppBar
  - Form sudah terisi dengan data event yang dipilih
  - Tombol: "Update Event" (bukan "Simpan Event")
  - Tidak ada tombol Batal/Bersihkan di bawah
  - Navigasi kembali setelah update

**Fitur:**
- ✅ Pre-filled form dengan data lama
- ✅ Update foto (tambah/hapus)
- ✅ Validasi sama seperti tambah
- ✅ Notifikasi sukses update

---

### 5️⃣ Halaman Media

**Lokasi:** Tab ketiga di Bottom Navigation

**Elemen UI:**

- **AppBar:**
  - Judul: "Media"
  - Icon Home & Bantuan

- **TabBar:**
  - **Tab Foto (📷):**
    - Grid galeri 3 kolom
    - Semua foto dari semua event
    - Icon placeholder jika belum ada foto
  - **Tab Video (🎬):**
    - List URL video
    - Icon play di setiap item
    - Tap untuk buka (placeholder)

**Fitur:**
- ✅ Galeri terpusat untuk semua foto
- ✅ List video terpusat
- ✅ Tab switching

---

## Popup dan Dialog

### 🎯 Dialog Konfirmasi Hapus Event

**Trigger:** Klik menu Hapus di Event Card atau Detail Event

**Elemen:**
- **Header:**
  - Icon: ⚠️ Warning (kuning)
  - Judul: "Hapus Event"
  - Tombol X di pojok kanan atas

- **Content:**
  - Pesan: "Apakah Anda yakin ingin menghapus event '[Nama Event]'? Tindakan ini tidak dapat dibatalkan."

- **Actions:**
  - **Tombol Batal (Outlined):**
    - Icon: ← Arrow back
    - Label: "Batal"
    - Fungsi: Tutup dialog tanpa hapus
  - **Tombol Hapus (Elevated, Merah):**
    - Icon: ✓ Check
    - Label: "Hapus"
    - Fungsi: Hapus event dan tutup dialog

**Hasil:**
- Jika Hapus: Event terhapus, notifikasi sukses, kembali ke daftar
- Jika Batal: Dialog tutup, tidak ada perubahan

---

### 📸 Dialog Pilih Sumber Foto

**Trigger:** Klik tombol "Tambah Foto" di form Tambah/Edit Event

**Elemen:**
- **Header:**
  - Icon: 📷 Add Photo (biru)
  - Judul: "Pilih Sumber Foto"
  - Tombol X di pojok kanan atas

- **Content:**
  - Teks: "Pilih sumber foto:"
  - **2 ListTile:**
    1. **Kamera:**
       - Icon: 📷 Camera (biru, 32px)
       - Judul: "Kamera"
       - Subtitle: "Ambil foto baru"
       - Border rounded
    2. **Galeri:**
       - Icon: 🖼️ Photo Library (hijau, 32px)
       - Judul: "Galeri"
       - Subtitle: "Pilih dari galeri"
       - Border rounded

- **Actions:**
  - **Tombol Batal (Outlined):**
    - Icon: ✕ Close
    - Label: "Batal"
    - Fungsi: Tutup dialog

**Hasil:**
- Pilih Kamera: Buka kamera native
- Pilih Galeri: Buka galeri foto native
- Foto terpilih ditambahkan ke list dan ditampilkan

---

### ℹ️ Dialog Bantuan Umum

**Trigger:** Klik icon Bantuan (❓) di AppBar

**Elemen:**
- **Header:**
  - Icon: ℹ️ Info (biru)
  - Judul: "Bantuan"
  - Tombol X di pojok kanan atas

- **Content:**
  - Penjelasan fitur halaman saat ini
  - **Contoh untuk Halaman Daftar:**
    - "Halaman ini menampilkan daftar semua event Anda."
    - Daftar fitur dengan icon
  - **Contoh untuk Detail Event:**
    - "Halaman ini menampilkan detail lengkap event."
    - Daftar aksi yang bisa dilakukan

- **Actions:**
  - **Tombol Kembali (Outlined):**
    - Icon: ← Arrow back
    - Label: "Kembali"
    - Padding 20x12

**Fitur:**
- ✅ Konteks-aware (konten berbeda per halaman)
- ✅ Penjelasan fitur yang tersedia
- ✅ Panduan penggunaan

---

### ✅ Dialog Sukses

**Trigger:** Setelah berhasil simpan/update/hapus event

**Elemen:**
- **Header:**
  - Icon: ✓ Check Circle (hijau)
  - Judul: "Berhasil"
  - Tombol X di pojok kanan atas

- **Content:**
  - Pesan sukses: "Event berhasil ditambahkan!" / "Event berhasil diperbarui!" / dll.

- **Actions:**
  - **Tombol OK (Elevated, Hijau):**
    - Icon: ✓ Check
    - Label: "OK"
    - Padding 20x12

**Auto-dismiss:** Dialog otomatis tutup setelah 2 detik

---

### ❌ Dialog Error

**Trigger:** Saat terjadi error (gagal simpan, gagal load foto, dll)

**Elemen:**
- **Header:**
  - Icon: ❌ Error (merah)
  - Judul: "Error"
  - Tombol X di pojok kanan atas

- **Content:**
  - Pesan error: "Gagal menyimpan event: [detail error]"

- **Actions:**
  - **Tombol OK (Elevated, Merah):**
    - Icon: ✓ Check
    - Label: "OK"
    - Padding 20x12

---

### ⚠️ Dialog Loading

**Trigger:** Saat proses penyimpanan/loading data

**Elemen:**
- **Header:**
  - Icon: ⏳ Hourglass (biru)
  - Judul: "Memproses"

- **Content:**
  - CircularProgressIndicator (spinner)
  - Pesan: "Mohon tunggu..."

**Behavior:**
- Tidak bisa ditutup manual
- BarrierDismissible: false
- Otomatis tutup setelah proses selesai

---

## Fitur-Fitur Utama

### 1. 📝 Manajemen Event
- **Tambah Event Baru**
  - Form lengkap dengan validasi
  - Support foto dari kamera/galeri
  - Support video URL
  - Auto-save ke file lokal (JSON)

- **Edit Event**
  - Update semua field
  - Tambah/hapus foto
  - Simpan perubahan ke file

- **Hapus Event**
  - Konfirmasi sebelum hapus
  - Hapus permanent dari storage

### 2. 🔍 Pencarian & Filter
- **Search Real-time**
  - Pencarian berdasarkan judul dan deskripsi
  - Debouncing untuk performa
  - Clear button

- **Filter Kategori**
  - Filter: Semua, Seminar, Ulang Tahun, Kampus, Lainnya
  - Update real-time
  - Counter hasil filter

### 3. 📷 Manajemen Media
- **Foto:**
  - Ambil dari kamera
  - Pilih dari galeri
  - Preview real-time
  - Hapus foto individual
  - Galeri terpusat di tab Media

- **Video:**
  - Input URL video
  - List terpusat di tab Media
  - Placeholder untuk playback

### 4. 💾 Penyimpanan Data
- **File-based Storage:**
  - Data disimpan dalam format JSON
  - Path: App Documents Directory/events.json
  - Auto-load saat app start
  - Auto-save setiap perubahan

- **Data Persistence:**
  - Event dengan UUID unik
  - Timestamp created_at
  - Relasi foto dengan event
  - Support offline (no internet needed)

### 5. 🎨 UI/UX Features
- **Material 3 Design:**
  - Modern, clean interface
  - Konsisten color scheme
  - Smooth animations

- **Responsive:**
  - Adaptive layout
  - Support berbagai ukuran layar
  - Safe area handling

- **Feedback:**
  - SnackBar untuk notifikasi cepat
  - Dialog untuk konfirmasi/error
  - Loading states
  - Empty states dengan ilustrasi

### 6. 🌐 Lokalisasi
- **Bahasa Indonesia:**
  - Format tanggal Indonesia
  - Format waktu 24 jam
  - Nama hari dalam Bahasa Indonesia

### 7. 🔄 Navigation
- **Bottom Navigation:**
  - 3 tab utama
  - Indicator aktif
  - Smooth transition

- **Deep Navigation:**
  - Detail event
  - Edit event
  - Back navigation konsisten

- **Quick Actions:**
  - FAB untuk tambah cepat
  - Menu kontekstual di card
  - Shortcut di detail page

---

## Kategori Event

### 📚 Seminar
- Icon: 📚 Book
- Warna: Biru
- Untuk: Seminar, workshop, training

### 🎂 Ulang Tahun
- Icon: 🎂 Cake
- Warna: Pink
- Untuk: Birthday party, anniversary

### 🎓 Kampus
- Icon: 🎓 Graduation Cap
- Warna: Ungu
- Untuk: Kegiatan kampus, kuliah, ujian

### 📌 Lainnya
- Icon: 📌 Pin
- Warna: Hijau
- Untuk: Event umum lainnya

---

## Tips Penggunaan

### ✨ Tips Efektif:

1. **Gunakan Foto Berkualitas:**
   - Ambil foto dengan pencahayaan baik
   - Foto akan di-resize otomatis ke 1920x1080
   - Quality 85% untuk file size optimal

2. **Beri Deskripsi Jelas:**
   - Tulis deskripsi detail untuk referensi
   - Support multiline (tekan Enter untuk baris baru)

3. **Manfaatkan Kategori:**
   - Kategorikan event dengan tepat
   - Gunakan filter untuk pencarian cepat

4. **Backup Data:**
   - Data tersimpan di: `/data/user/0/com.example.app/app_flutter/events.json`
   - Pertimbangkan backup manual file ini

5. **Pull to Refresh:**
   - Tarik ke bawah di list event untuk refresh
   - Gunakan saat data tidak sinkron

---

## Troubleshooting

### ❓ Masalah Umum:

**Q: Foto tidak muncul setelah dipilih?**
- A: Pastikan memberikan permission kamera/galeri
- Cek apakah file masih ada di perangkat

**Q: Event hilang setelah restart app?**
- A: Data seharusnya persist. Cek file events.json
- Pastikan app punya permission storage

**Q: Tidak bisa tambah foto?**
- A: Pastikan package image_picker terinstall
- Jalankan `flutter pub get`
- Restart app

**Q: Error MissingPluginException?**
- A: Restart aplikasi / rebuild
- Hot restart (tidak cukup hot reload)

---

## Kontak & Support

Untuk bantuan lebih lanjut atau melaporkan bug:
- **Repository:** [Link ke repo]
- **Email:** [Email support]
- **Version:** 1.0.0

---

**© 2025 My Event Planner - Kelola Event Anda dengan Mudah! 🎉**
