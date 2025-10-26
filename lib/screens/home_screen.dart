import 'package:flutter/material.dart';
import 'event_list_tab.dart';
import 'add_event_tab.dart';
import 'media_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  List<Widget> _buildPages() {
    return [
      const EventListTab(),
      AddEventTab(
        onEventSaved: () {
          // Switch to Daftar tab after saving event
          setState(() => _index = 0);
        },
      ),
      const MediaTab(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Event Planner'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        automaticallyImplyLeading: false, // tidak ada tombol back di home
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => _showHomeHelpDialog(context),
            tooltip: 'Bantuan',
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(index: _index, children: _buildPages()),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list_outlined),
            selectedIcon: Icon(Icons.list),
            label: 'Daftar',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Tambah',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Media',
          ),
        ],
      ),
    );
  }

  void _showHomeHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Row(
                children: [
                  Icon(Icons.help, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Panduan My Event Planner'),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 20),
              onPressed: () => Navigator.of(context).pop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Navigasi Bottom Bar:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 12),
              Text('📋 Daftar', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('   Lihat dan kelola semua event Anda'),
              SizedBox(height: 8),
              Text('➕ Tambah', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('   Buat event baru'),
              SizedBox(height: 8),
              Text('📸 Media', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('   Lihat galeri foto dan video event'),
              SizedBox(height: 16),
              Text(
                'Tips:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('• Gunakan bottom navigation untuk berpindah antar tab'),
              Text('• Tombol Back (←) dan Home (🏠) ada di halaman detail'),
              Text('• Tap ikon Help (❓) untuk bantuan'),
            ],
          ),
        ),
        actions: [
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Kembali'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
