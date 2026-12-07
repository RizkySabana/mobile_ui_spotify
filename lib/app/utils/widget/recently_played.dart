
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class RecentlyPlayed extends StatelessWidget {
  const RecentlyPlayed({super.key});

  final List<Map<String, dynamic>> songs = const [
    {
      'title': 'Starboy',
      'artist': 'The Weeknd',
      'color': Colors.red,
    },
    {
      'title': 'Blinding Lights',
      'artist': 'The Weeknd',
      'color': Colors.deepPurple,
    },
    {
      'title': 'As It Was',
      'artist': 'Harry Styles',
      'color': Colors.blue,
    },
    {
      'title': 'Die For You',
      'artist': 'The Weeknd',
      'color': Colors.brown,
    },
  ];

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width >= 800;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: songs.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        mainAxisExtent: 210,
      ),
      itemBuilder: (context, index) {
        final song = songs[index];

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
                    color: AppColors.primaryText,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                song['title'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                song['artist'],
                style: const TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
