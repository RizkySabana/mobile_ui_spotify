
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class MadeForYou extends StatelessWidget {
  const MadeForYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.auto_awesome,
            color: AppColors.spotifyGreen,
            size: 35,
          ),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Made for you',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Discover music you will love',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.play_circle_filled,
            color: AppColors.spotifyGreen,
            size: 40,
          ),
        ],
      ),
    );
  }
}
