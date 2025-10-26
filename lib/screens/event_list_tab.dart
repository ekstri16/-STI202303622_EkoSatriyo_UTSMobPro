import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/file_service.dart';
import '../widgets/event_card.dart';
import '../widgets/custom_dialog.dart';
import 'event_detail_screen.dart';
import 'add_event_tab.dart';

class EventListTab extends StatefulWidget {
  const EventListTab({super.key});

  @override
  State<EventListTab> createState() => _EventListTabState();
}

class _EventListTabState extends State<EventListTab> {
  final FileService _fileService = FileService();
  List<Event> _events = [];
  List<Event> _filteredEvents = [];
  bool _isLoading = true;
  String _selectedCategory = 'Semua';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() => _isLoading = true);
    try {
      final events = await _fileService.loadEvents();
      setState(() {
        _events = events;
        _filterEvents();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        CustomDialog.showErrorDialog(
          context: context,
          title: 'Error',
          message: 'Gagal memuat data event: $e',
        );
      }
    }
  }

  void _filterEvents() {
    List<Event> filtered = _events;

    // Filter by category
    if (_selectedCategory != 'Semua') {
      filtered = filtered
          .where((event) => event.category == _selectedCategory)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (event) =>
                event.title.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                event.description.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Sort by date (upcoming first)
    filtered.sort((a, b) => a.date.compareTo(b.date));

    setState(() {
      _filteredEvents = filtered;
    });
  }

  Future<void> _deleteEvent(Event event) async {
    final confirmed = await CustomDialog.showConfirmDialog(
      context: context,
      title: 'Hapus Event',
      message: 'Apakah Anda yakin ingin menghapus event "${event.title}"?',
      confirmText: 'Hapus',
      confirmColor: Colors.red,
    );

    if (confirmed) {
      try {
        await _fileService.deleteEvent(event.id);
        await _loadEvents();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Event "${event.title}" berhasil dihapus'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          CustomDialog.showErrorDialog(
            context: context,
            title: 'Error',
            message: 'Gagal menghapus event: $e',
          );
        }
      }
    }
  }

  void _editEvent(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEventTab(eventToEdit: event)),
    ).then((_) => _loadEvents());
  }

  void _viewEventDetail(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EventDetailScreen(event: event)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari event...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                    _filterEvents();
                  },
                ),
                const SizedBox(height: 12),
                // Category Filter
                Row(
                  children: [
                    const Text('Kategori: '),
                    Expanded(
                      child: DropdownButton<String>(
                        value: _selectedCategory,
                        isExpanded: true,
                        items: ['Semua', ...EventCategory.all]
                            .map(
                              (category) => DropdownMenuItem(
                                value: category,
                                child: Text(category),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value ?? 'Semua';
                          });
                          _filterEvents();
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Events List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredEvents.isEmpty
                ? _buildEmptyState()
                : RefreshIndicator(
                    onRefresh: _loadEvents,
                    child: ListView.builder(
                      itemCount: _filteredEvents.length,
                      itemBuilder: (context, index) {
                        final event = _filteredEvents[index];
                        return EventCard(
                          event: event,
                          onTap: () => _viewEventDetail(event),
                          onEdit: () => _editEvent(event),
                          onDelete: () => _deleteEvent(event),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddEventTab()),
          ).then((_) => _loadEvents());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isNotEmpty || _selectedCategory != 'Semua'
                ? 'Tidak ada event yang sesuai dengan filter'
                : 'Belum ada event tersimpan',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty || _selectedCategory != 'Semua'
                ? 'Coba ubah kata kunci pencarian atau filter kategori'
                : 'Tambahkan event pertama Anda dengan menekan tombol +',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          if (_searchQuery.isNotEmpty || _selectedCategory != 'Semua') ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _searchQuery = '';
                  _selectedCategory = 'Semua';
                });
                _filterEvents();
              },
              child: const Text('Reset Filter'),
            ),
          ],
        ],
      ),
    );
  }
}
