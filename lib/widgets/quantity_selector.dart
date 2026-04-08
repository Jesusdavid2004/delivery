import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const QuantitySelector({
    super.key, required this.quantity,
    required this.onIncrement, required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      _Btn(icon: Icons.remove, onTap: onDecrement),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Text('$quantity', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700))),
      _Btn(icon: Icons.add, onTap: onIncrement),
    ]);
  }
}

class _Btn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _Btn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: Container(
      width: 32, height: 32,
      decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: AppColors.shadowColor, blurRadius: 4)]),
      child: Icon(icon, color: AppColors.white, size: 18),
    ));
  }
}