
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 15,
      ),
      child: Row(
        children: [
          // Navigation Button
          const Icon(
            Icons.arrow_back_ios,
            color: AppColors.primaryText,
            size: 20,
          ),
          const SizedBox(width: 15),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.primaryText,
            size: 20,
          ),

          const Spacer(),

          // User Profile
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.cardHover,
            child: Icon(
              Icons.person,
              color: AppColors.primaryText,
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          const Text(
            'Rizky',
            style: TextStyle(
              color: AppColors.primaryText,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 5),

          const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.primaryText,
          ),
        ],
      ),
    );
  }
}
