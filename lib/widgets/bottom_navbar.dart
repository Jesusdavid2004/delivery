import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';

class AppBottomNavbar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  const AppBottomNavbar({super.key, required this.currentIndex, required this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    final items = [
      [Icons.home_outlined, Icons.home, AppStrings.navHome],
      [Icons.receipt_outlined, Icons.receipt, AppStrings.navOrders],
      [Icons.chat_outlined, Icons.chat, AppStrings.navSupport],
      [Icons.favorite_outline, Icons.favorite, AppStrings.navFavorites],
    ];

    return Container(
      decoration: const BoxDecoration(color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        boxShadow: [BoxShadow(color: AppColors.shadowColor, blurRadius: 16, offset: Offset(0, -4))]),
      child: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final isActive = i == currentIndex;
            return GestureDetector(onTap: () => onTabSelected(i), child: Column(
              mainAxisSize: MainAxisSize.min, children: [
                Icon(isActive ? items[i][1] as IconData : items[i][0] as IconData,
                  color: isActive ? AppColors.primary : AppColors.secondaryText, size: 24),
                if (isActive) Container(margin: const EdgeInsets.only(top: 4),
                  width: 5, height: 5, decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle)),
              ],
            ));
          }),
        ),
      )),
    );
  }
}