import 'package:flutter/material.dart';

void main() {
  runApp(const SpotifyApp());
}

class SpotifyApp extends StatelessWidget {
  const SpotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spotify UI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF1DB954),
      ),
      home: const SpotifyHome(),
    );
  }
}

class SpotifyHome extends StatefulWidget {
  const SpotifyHome({super.key});

  @override
  State<SpotifyHome> createState() => _SpotifyHomeState();
}

class _SpotifyHomeState extends State<SpotifyHome> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> playlists = [
    {
      'title': 'Daily Mix 1',
      'subtitle': 'Your daily music mix',
      'color': Colors.deepPurple,
      'icon': Icons.music_note,
    },
    {
      'title': 'Discover Weekly',
      'subtitle': 'Your weekly mixtape',
      'color': Colors.blue,
      'icon': Icons.album,
    },
    {
      'title': 'Release Radar',
      'subtitle': 'New releases for you',
      'color': Colors.red,
      'icon': Icons.radar,
    },
    {
      'title': 'Chill Hits',
      'subtitle': 'Relax and enjoy',
      'color': Colors.teal,
      'icon': Icons.headphones,
    },
  ];

  final List<Map<String, dynamic>> recentSongs = [
    {'title': 'Starboy', 'artist': 'The Weeknd', 'color': Colors.red},
    {
      'title': 'Blinding Lights',
      'artist': 'The Weeknd',
      'color': Colors.deepPurple,
    },
    {'title': 'As It Was', 'artist': 'Harry Styles', 'color': Colors.blue},
    {'title': 'Die For You', 'artist': 'The Weeknd', 'color': Colors.brown},
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 800;

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                if (isDesktop) _buildSidebar(),

                Expanded(
                  child: Column(
                    children: [
                      _buildHeader(),

                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildCategory(),

                              const SizedBox(height: 30),

                              const Text(
                                'Good evening',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              _buildPlaylistGrid(isDesktop),

                              const SizedBox(height: 35),

                              const Text(
                                'Recently Played',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              _buildRecentSongs(isDesktop),

                              const SizedBox(height: 30),

                              const Text(
                                'Made For You',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              _buildMadeForYou(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          bottomNavigationBar: isDesktop ? null : _buildBottomNavigation(),
        );
      },
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 230,
      color: Colors.black,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.circle, color: Color(0xFF1DB954), size: 32),
              SizedBox(width: 10),
              Text(
                'Spotify',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 45),

          _sidebarItem(Icons.home, 'Home', 0),
          _sidebarItem(Icons.search, 'Search', 1),
          _sidebarItem(Icons.library_music, 'Your Library', 2),

          const Divider(color: Colors.white24, height: 40),

          _sidebarItem(Icons.add_box, 'Create Playlist', 3),
          _sidebarItem(Icons.favorite, 'Liked Songs', 4),

          const Spacer(),

          const Text(
            'Privacy  •  Terms',
            style: TextStyle(color: Colors.white54, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _sidebarItem(IconData icon, String title, int index) {
    bool selected = selectedIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: selected ? Colors.white : Colors.white60),
            const SizedBox(width: 15),
            Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : Colors.white60,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Row(
        children: [
          const Icon(Icons.arrow_back_ios, size: 20),
          const SizedBox(width: 15),
          const Icon(Icons.arrow_forward_ios, size: 20),

          const Spacer(),

          const CircleAvatar(
            radius: 17,
            backgroundColor: Color(0xFF333333),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),

          const SizedBox(width: 10),

          const Text('Rizky', style: TextStyle(fontWeight: FontWeight.bold)),

          const Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }

  Widget _buildCategory() {
    return Row(
      children: [
        _categoryChip('All', true),
        const SizedBox(width: 10),
        _categoryChip('Music', false),
        const SizedBox(width: 10),
        _categoryChip('Podcasts', false),
      ],
    );
  }

  Widget _categoryChip(String title, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF1DB954) : const Color(0xFF333333),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.black : Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPlaylistGrid(bool isDesktop) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: playlists.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 2 : 1,
        crossAxisSpacing: 15,
        mainAxisSpacing: 12,
        mainAxisExtent: 75,
      ),
      itemBuilder: (context, index) {
        final playlist = playlists[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF282828),
            borderRadius: BorderRadius.circular(5),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Container(
                width: 75,
                color: playlist['color'],
                child: Icon(playlist['icon'], size: 35, color: Colors.white),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Text(
                  playlist['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(right: 15),
                child: Icon(
                  Icons.play_circle_filled,
                  color: Color(0xFF1DB954),
                  size: 35,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecentSongs(bool isDesktop) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: recentSongs.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        mainAxisExtent: 210,
      ),
      itemBuilder: (context, index) {
        final song = recentSongs[index];

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF181818),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: song['color'],
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Icon(
                    Icons.music_note,
                    size: 65,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                song['title'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                song['artist'],
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMadeForYou() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF242424),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome, color: Color(0xFF1DB954), size: 35),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Made for you',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                SizedBox(height: 5),
                Text(
                  'Discover music you will love',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Icon(Icons.play_circle_fill, color: Color(0xFF1DB954), size: 40),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomNavigationBar(
      currentIndex: selectedIndex > 2 ? 0 : selectedIndex,
      onTap: (index) {
        setState(() {
          selectedIndex = index;
        });
      },
      backgroundColor: Colors.black,
      selectedItemColor: const Color(0xFF1DB954),
      unselectedItemColor: Colors.white60,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
          icon: Icon(Icons.library_music),
          label: 'Library',
        ),
      ],
    );
  }
}
