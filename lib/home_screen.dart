
import 'package:flutter/material.dart';
import 'models.dart';
import 'widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 1; // Default to 'Explore' as per UI
  String _activeCategory = 'All';

  final List<String> _categories = [
    'All',
    'Couple',
    'Family',
    'Half Saree',
    'Portrait',
    'Wedding'
  ];

  final List<PoseModel> _poses = [
    PoseModel(
      title: 'Standing Lean',
      category: 'Portrait • Indoor',
      imageUrl: 'https://picsum.photos/seed/pose1/400/600',
      isFavorite: true,
    ),
    PoseModel(
      title: 'Sitting Cross-Legged',
      category: 'Casual • Lifestyle',
      imageUrl: 'https://picsum.photos/seed/pose2/400/600',
      isFavorite: false,
    ),
    PoseModel(
      title: 'Traditional Grace',
      category: 'Wedding • Culture',
      imageUrl: 'https://picsum.photos/seed/pose3/400/600',
      isFavorite: false,
    ),
    PoseModel(
      title: 'Editorial Gaze',
      category: 'Editorial • Studio',
      imageUrl: 'https://picsum.photos/seed/pose4/400/600',
      isFavorite: false,
    ),
    PoseModel(
      title: 'Hand in Hand',
      category: 'Couple • Outdoors',
      imageUrl: 'https://picsum.photos/seed/pose5/400/600',
      isFavorite: true,
    ),
    PoseModel(
      title: 'Candid Smile',
      category: 'Solo • Lifestyle',
      imageUrl: 'https://picsum.photos/seed/pose6/400/600',
      isFavorite: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.camera_enhance,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Posey',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune, size: 28),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Categories
          SizedBox(
            height: 60,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = _categories[index];
                return CategoryChip(
                  label: category,
                  isActive: _activeCategory == category,
                  onTap: () => setState(() => _activeCategory = category),
                );
              },
            ),
          ),
          // Grid Content
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: _poses.length,
                  itemBuilder: (context, index) {
                    return PoseCard(pose: _poses[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'HOME',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'EXPLORE',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'SAVED',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'PROFILE',
          ),
        ],
      ),
    );
  }
}
