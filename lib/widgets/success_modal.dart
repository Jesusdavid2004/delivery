import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import 'custom_button.dart';

class SuccessModal extends StatelessWidget {
  final VoidCallback onGoBack;
  const SuccessModal({super.key, required this.onGoBack});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Padding(padding: const EdgeInsets.all(32), child: Column(
        mainAxisSize: MainAxisSize.min, children: [
          Container(width: 80, height: 80,
            decoration: BoxDecoration(shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 3)),
            child: const Icon(Icons.check, color: AppColors.primary, size: 44)),
          const SizedBox(height: 24),
          Text(AppStrings.successTitle, style: GoogleFonts.poppins(
            fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary)),
          const SizedBox(height: 12),
          Text(AppStrings.successMessage, textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 13, color: AppColors.secondaryText, height: 1.6)),
          const SizedBox(height: 28),
          CustomButton(label: AppStrings.goBack, onPressed: onGoBack),
        ],
      )),
    );
  }
}