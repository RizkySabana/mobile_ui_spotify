
import 'package:flutter/material.dart';
import '../style/app_colors.dart';

class CategoryMenu extends StatefulWidget {
  const CategoryMenu({super.key});

  @override
  State<CategoryMenu> createState() => _CategoryMenuState();
}

class _CategoryMenuState extends State<CategoryMenu> {
  int selectedIndex = 0;

  final List<String> categories = [
    'All',
    'Music',
    'Podcasts',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        categories.length,
        (index) {
          bool isSelected = selectedIndex == index;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(25),
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.spotifyGreen
                      : AppColors.cardHover,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected
                        ? Colors.black
                        : AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
