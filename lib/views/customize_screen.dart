import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/delivery_controller.dart';
import '../widgets/spicy_slider.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/custom_button.dart';
import 'payment_screen.dart';

class CustomizeScreen extends StatelessWidget {
  const CustomizeScreen({super.key});

  static const Map<String, String> _toppingEmojis = {
    'Tomato': '🍅',
    'Onion': '🧅',
    'Pickles': '🥒',
    'Bacon': '🥓',
  };

  static const Map<String, String> _sideEmojis = {
    'Fries': '🍟',
    'Coleslaw': '🥗',
    'Salad': '🥬',
    'Onion Rings': '🧅',
  };

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<DeliveryController>();
    final product = ctrl.selectedProduct!;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: CircleAvatar(
              backgroundColor: AppColors.lightBackground,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primaryText,
                size: 18,
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: AppColors.lightBackground,
              child: const Icon(Icons.search, color: AppColors.primaryText),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Imagen del producto ──────────────────────
            Center(
              child: Text(
                product.imageUrl,
                style: const TextStyle(fontSize: 110),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppStrings.customizeTitle,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              AppStrings.customizeSubtitle,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 20),

            // ── Spicy slider ─────────────────────────────
            SpicySlider(
              value: ctrl.spicyLevel,
              onChanged: ctrl.updateSpicyLevel,
            ),
            const SizedBox(height: 16),

            // ── Quantity ──────────────────────────────────
            Row(
              children: [
                Text(
                  AppStrings.portion,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                QuantitySelector(
                  quantity: ctrl.quantity,
                  onIncrement: ctrl.incrementQuantity,
                  onDecrement: ctrl.decrementQuantity,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Toppings ──────────────────────────────────
            Text(
              AppStrings.toppings,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _OptionGrid(
              items: ctrl.availableToppings,
              selected: ctrl.selectedToppings,
              emojis: _toppingEmojis,
              onToggle: ctrl.toggleTopping,
            ),
            const SizedBox(height: 24),

            // ── Side options ──────────────────────────────
            Text(
              AppStrings.sideOptions,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _OptionGrid(
              items: ctrl.availableSideOptions,
              selected: ctrl.selectedSideOptions,
              emojis: _sideEmojis,
              onToggle: ctrl.toggleSideOption,
            ),
          ],
        ),
      ),

      // ── Bottom bar ────────────────────────────────────
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.totalLabel,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
                Text(
                  ctrl.formattedSubtotal,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryText,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomButton(
                label: AppStrings.orderNow,
                backgroundColor: AppColors.primary,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const PaymentScreen(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionGrid extends StatelessWidget {
  final List<String> items;
  final List<String> selected;
  final Map<String, String> emojis;
  final ValueChanged<String> onToggle;

  const _OptionGrid({
    required this.items,
    required this.selected,
    required this.emojis,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: items.map((item) {
        final isSelected = selected.contains(item);
        return GestureDetector(
          onTap: () => onToggle(item),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.1)
                  : AppColors.lightBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emojis[item] ?? '🍴',
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 4),
                Text(
                  item,
                  style: GoogleFonts.poppins(
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}