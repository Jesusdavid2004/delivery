import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({super.key, required this.label,
    required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.chipUnselected,
        borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: GoogleFonts.poppins(
        fontSize: 13, fontWeight: FontWeight.w600,
        color: isSelected ? AppColors.white : AppColors.secondaryText)),
    ));
  }
}