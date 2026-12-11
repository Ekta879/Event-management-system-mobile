import 'package:flutter/material.dart';

import '../widgets/app_colors_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _categories = ['All', 'Music', 'Festivals', 'Community'];
  static const _events = [
    _GatherlyEvent(
      title: 'City Lights Music Festival',
      category: 'Music',
      date: 'Sat, Dec 19 · 6:00 PM',
      location: 'Kathmandu Arena',
      price: 'From Rs. 1,500',
      imagePath: 'assets/images/splash_screen.png',
    ),
    _GatherlyEvent(
      title: 'Sunset Sessions',
      category: 'Festivals',
      date: 'Sun, Dec 20 · 4:00 PM',
      location: 'Godavari',
      price: 'From Rs. 800',
      imagePath: 'assets/images/on_boarding2.png',
    ),
    _GatherlyEvent(
      title: 'Gatherly Community Meetup',
      category: 'Community',
      date: 'Fri, Dec 25 · 5:00 PM',
      location: 'Thamel',
      price: 'Free',
    ),
  ];

  final _searchController = TextEditingController();
  final _savedEventTitles = <String>{};
  String _selectedCategory = 'All';
  int _selectedTab = 0;

  List<_GatherlyEvent> get _filteredEvents {
    final query = _searchController.text.trim().toLowerCase();
    return _events.where((event) {
      final matchesCategory =
          _selectedCategory == 'All' || event.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          event.title.toLowerCase().contains(query) ||
          event.location.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<_GatherlyEvent> get _savedEvents => _events
      .where((event) => _savedEventTitles.contains(event.title))
      .toList();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSaved(_GatherlyEvent event) {
    setState(() {
      if (!_savedEventTitles.add(event.title)) {
        _savedEventTitles.remove(event.title);
      }
    });
  }

  void _showEventDetails(_GatherlyEvent event) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.loginBackground,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            _eventDetail(Icons.calendar_month_outlined, event.date),
            const SizedBox(height: 12),
            _eventDetail(Icons.location_on_outlined, event.location),
            const SizedBox(height: 12),
            _eventDetail(Icons.confirmation_number_outlined, event.price),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Got it'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryGreen),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: SafeArea(
        child: IndexedStack(
          index: _selectedTab,
          children: [
            _buildExplorePage(),
            _buildSavedPage(),
            _buildProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE6EFEB),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildExplorePage() {
    final events = _filteredEvents;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        Row(
          children: [
            Image.asset(
              'assets/icons/event_logo.png',
              width: 42,
              height: 42,
              color: AppColors.primaryGreen,
              colorBlendMode: BlendMode.srcIn,
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gatherly',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Find your next experience',
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Profile',
              onPressed: () => setState(() => _selectedTab = 2),
              icon: const Icon(Icons.person_outline),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            Icon(Icons.location_on_outlined, color: AppColors.primaryGreen),
            SizedBox(width: 6),
            Text(
              'Kathmandu, Nepal',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Search events or places',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Categories',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _categories.map((category) {
            final selected = category == _selectedCategory;
            return ChoiceChip(
              label: Text(category),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              selectedColor: AppColors.primaryGreen,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: selected ? Colors.white : AppColors.primaryGreen,
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide.none,
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        const Text(
          'Featured event',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildFeaturedEvent(_events.first),
        const SizedBox(height: 26),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Upcoming events',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Text(
              '${events.length} found',
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (events.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 28),
            child: Center(child: Text('No events match your search.')),
          )
        else
          SizedBox(
            height: 278,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: events.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) => _buildEventCard(events[index]),
            ),
          ),
      ],
    );
  }

  Widget _buildFeaturedEvent(_GatherlyEvent event) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        height: 220,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(event.imagePath!, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xD9000000)],
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      event.category.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.primaryGreen,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    event.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${event.date} · ${event.location}',
                          style: const TextStyle(color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton.filled(
                        tooltip: 'View event details',
                        onPressed: () => _showEventDetails(event),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryGreen,
                        ),
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(_GatherlyEvent event) {
    final saved = _savedEventTitles.contains(event.title);
    return SizedBox(
      width: 250,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _showEventDetails(event),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 132,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (event.imagePath != null)
                      Image.asset(event.imagePath!, fit: BoxFit.cover)
                    else
                      const ColoredBox(
                        color: Color(0xFFE6EFEB),
                        child: Icon(
                          Icons.groups_outlined,
                          color: AppColors.primaryGreen,
                          size: 48,
                        ),
                      ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton.filled(
                        tooltip: saved ? 'Remove from saved' : 'Save event',
                        onPressed: () => _toggleSaved(event),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryGreen,
                        ),
                        icon: Icon(
                          saved ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.category,
                      style: const TextStyle(
                        color: AppColors.registerPink,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      event.date,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSavedPage() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          'Saved events',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Keep the events you love close by.',
          style: TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 24),
        if (_savedEvents.isEmpty)
          _buildEmptyState(
            icon: Icons.favorite_border,
            title: 'Nothing saved yet',
            message: 'Tap the heart on an event to save it here.',
            buttonLabel: 'Explore events',
            onPressed: () => setState(() => _selectedTab = 0),
          )
        else
          ..._savedEvents.map(
            (event) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _buildEventCard(event),
            ),
          ),
      ],
    );
  }

  Widget _buildProfilePage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/event_logo.png',
              width: 72,
              height: 72,
              color: AppColors.primaryGreen,
              colorBlendMode: BlendMode.srcIn,
            ),
            const SizedBox(height: 16),
            const Text(
              'Welcome to Gatherly',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your profile and event preferences will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Log out'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
    required String buttonLabel,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Column(
        children: [
          Icon(icon, size: 48, color: AppColors.primaryGreen),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
            ),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}

class _GatherlyEvent {
  const _GatherlyEvent({
    required this.title,
    required this.category,
    required this.date,
    required this.location,
    required this.price,
    this.imagePath,
  });

  final String title;
  final String category;
  final String date;
  final String location;
  final String price;
  final String? imagePath;
}
