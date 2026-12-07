
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      color: AppColors.secondaryBg,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Spotify Logo
          const Row(
            children: [
              Icon(
                Icons.circle,
                color: AppColors.spotifyGreen,
                size: 32,
              ),
              SizedBox(width: 10),
              Text(
                'Spotify',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryText,
                ),
              ),
            ],
          ),

          const SizedBox(height: 45),

          // Main Menu
          _menuItem(Icons.home, 'Home'),
          _menuItem(Icons.search, 'Search'),
          _menuItem(Icons.library_music, 'Your Library'),

          const Divider(
            color: Colors.white24,
            height: 40,
          ),

          // Library Menu
          _menuItem(Icons.add_box, 'Create Playlist'),
          _menuItem(Icons.favorite, 'Liked Songs'),

          const Spacer(),

          const Text(
            'Privacy  •  Terms',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.secondaryText,
            size: 24,
          ),
          const SizedBox(width: 15),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
