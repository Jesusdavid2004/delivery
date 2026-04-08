import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final bool  isLoading;
  final Widget? prefixWidget;

  const CustomButton({
    super.key, required this.label, required this.onPressed,
    this.backgroundColor = AppColors.primary, this.textColor = AppColors.white,
    this.isLoading = false, this.prefixWidget,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, height: 52,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: isLoading
            ? const SizedBox(width: 22, height: 22,
                child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 2))
            : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (prefixWidget != null) ...[prefixWidget!, const SizedBox(width: 8)],
                Text(label, style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w700, color: textColor)),
              ]),
      ),
    );
  }
}