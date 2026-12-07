
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class PlaylistCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color cardColor;
  final IconData icon;

  const PlaylistCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.cardColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Container(
            width: 75,
            color: cardColor,
            child: Icon(
              icon,
              size: 35,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.play_circle_filled,
              color: AppColors.spotifyGreen,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }
}
