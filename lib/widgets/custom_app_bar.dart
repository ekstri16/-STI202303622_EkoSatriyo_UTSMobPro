import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showHomeButton;
  final bool showHelpButton;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final VoidCallback? onHomePressed;
  final VoidCallback? onHelpPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.showHomeButton = true,
    this.showHelpButton = true,
    this.actions,
    this.onBackPressed,
    this.onHomePressed,
    this.onHelpPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      centerTitle: true,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
          : null,
      actions: [
        if (showHomeButton)
          IconButton(
            icon: const Icon(Icons.home),
            onPressed:
                onHomePressed ??
                () => Navigator.popUntil(context, (route) => route.isFirst),
            tooltip: 'Kembali ke Beranda',
          ),
        if (showHelpButton)
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: onHelpPressed ?? () => _showHelpDialog(context),
            tooltip: 'Bantuan',
          ),
        if (actions != null) ...actions!,
      ],
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.help, color: Colors.blue),
            SizedBox(width: 8),
            Text('Bantuan'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Navigasi Aplikasi:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildHelpItem(
                Icons.arrow_back,
                'Kembali',
                'Kembali ke halaman sebelumnya',
              ),
              _buildHelpItem(
                Icons.home,
                'Beranda',
                'Kembali ke halaman utama aplikasi',
              ),
              _buildHelpItem(
                Icons.help_outline,
                'Bantuan',
                'Menampilkan informasi bantuan ini',
              ),
              const SizedBox(height: 16),
              const Text(
                'Fitur Utama:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildHelpItem(
                Icons.list,
                'Daftar Event',
                'Melihat semua event yang telah dibuat',
              ),
              _buildHelpItem(
                Icons.add,
                'Tambah Event',
                'Membuat event baru dengan detail lengkap',
              ),
              _buildHelpItem(
                Icons.photo_library,
                'Media',
                'Melihat galeri foto dan video event',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  description,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Helper function untuk membuat AppBar standar
AppBar buildStandardAppBar({
  required BuildContext context,
  required String title,
  bool showBackButton = true,
  bool showHomeButton = true,
  bool showHelpButton = true,
  List<Widget>? actions,
  VoidCallback? onBackPressed,
  VoidCallback? onHomePressed,
  VoidCallback? onHelpPressed,
}) {
  return AppBar(
    title: Text(title),
    backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    centerTitle: true,
    leading: showBackButton
        ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onBackPressed ?? () => Navigator.pop(context),
            tooltip: 'Kembali',
          )
        : null,
    actions: [
      if (showHomeButton)
        IconButton(
          icon: const Icon(Icons.home),
          onPressed:
              onHomePressed ??
              () => Navigator.popUntil(context, (route) => route.isFirst),
          tooltip: 'Kembali ke Beranda',
        ),
      if (showHelpButton)
        IconButton(
          icon: const Icon(Icons.help_outline),
          onPressed: onHelpPressed ?? () => _showDefaultHelpDialog(context),
          tooltip: 'Bantuan',
        ),
      if (actions != null) ...actions,
    ],
  );
}

// Function untuk menampilkan dialog bantuan default
void _showDefaultHelpDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.help, color: Colors.blue),
          SizedBox(width: 8),
          Text('Bantuan'),
        ],
      ),
      content: const Text(
        'My Event Planner membantu Anda mengelola berbagai acara seperti seminar, ulang tahun, dan kegiatan kampus.\n\n'
        'Gunakan tombol navigasi untuk berpindah antar halaman:\n'
        '• ← Panah kiri: Kembali ke halaman sebelumnya\n'
        '• 🏠 Home: Kembali ke beranda\n'
        '• ❓ Tanda tanya: Menampilkan bantuan ini\n\n'
        'Fitur Utama:\n'
        '• Daftar Event: Melihat semua event\n'
        '• Tambah Event: Membuat event baru\n'
        '• Media: Galeri foto dan video',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Tutup'),
        ),
      ],
    ),
  );
}
