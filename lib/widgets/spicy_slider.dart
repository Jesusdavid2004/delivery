import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';

class SpicySlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const SpicySlider({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(AppStrings.spicy, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
      Row(children: [
        Text(AppStrings.mild, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.secondaryText)),
        Expanded(child: SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.primary,
            thumbColor: AppColors.primary,
            inactiveTrackColor: AppColors.lightRed.withValues(alpha: 0.3),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            trackHeight: 4,
          ),
          child: Slider(value: value, onChanged: onChanged),
        )),
        Text(AppStrings.hot, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.secondaryText)),
      ]),
    ]);
  }
}