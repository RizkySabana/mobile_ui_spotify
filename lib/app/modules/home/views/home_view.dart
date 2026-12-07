
import 'package:flutter/material.dart';

import '../../../utils/style/app_colors.dart';
import '../../../utils/widget/sidebar.dart';
import '../../../utils/widget/header.dart';
import '../../../utils/widget/category_menu.dart';
import '../../../utils/widget/playlist_card.dart';
import '../../../utils/widget/recently_played.dart';
import '../../../utils/widget/made_for_you.dart';
import '../../../utils/widget/bottom_navigation.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 800;

        return Scaffold(
          backgroundColor: AppColors.primaryBg,
          body: SafeArea(
            child: Row(
              children: [
                if (isDesktop) const SideBar(),

                Expanded(
                  child: Column(
                    children: [
                      const Header(),

                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CategoryMenu(),

                              const SizedBox(height: 30),

                              const Text(
                                'Good evening',
                                style: TextStyle(
                                  color: AppColors.primaryText,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              GridView.builder(
                                shrinkWrap: true,
                                physics:
                                    const NeverScrollableScrollPhysics(),
                                itemCount: playlists.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: isDesktop ? 2 : 1,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 12,
                                  mainAxisExtent: 75,
                                ),
                                itemBuilder: (context, index) {
                                  final playlist = playlists[index];

                                  return PlaylistCard(
                                    title: playlist['title'],
                                    subtitle: playlist['subtitle'],
                                    cardColor: playlist['color'],
                                    icon: playlist['icon'],
                                  );
                                },
                              ),

                              const SizedBox(height: 35),

                              const Text(
                                'Recently Played',
                                style: TextStyle(
                                  color: AppColors.primaryText,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              const RecentlyPlayed(),

                              const SizedBox(height: 30),

                              const Text(
                                'Made For You',
                                style: TextStyle(
                                  color: AppColors.primaryText,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                              const MadeForYou(),

                              const SizedBox(height: 20),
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

          bottomNavigationBar: isDesktop
              ? null
              : BottomNavigation(
                  currentIndex: selectedIndex,
                  onTap: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                ),
        );
      },
    );
  }
}
