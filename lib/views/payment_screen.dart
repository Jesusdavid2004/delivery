import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/delivery_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_modal.dart';
import 'home_screen.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<DeliveryController>();

    // Muestra el modal de éxito cuando el pago se complete
    if (ctrl.paymentSuccess) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => SuccessModal(
            onGoBack: () {
              ctrl.resetAfterSuccess();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (_) => false,
              );
            },
          ),
        );
      });
    }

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
            Text(
              AppStrings.orderSummary,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),

            // ── Resumen de precios ──────────────────────
            _SummaryRow(label: AppStrings.orderLabel,       value: ctrl.formattedSubtotal),
            _SummaryRow(label: AppStrings.taxesLabel,       value: ctrl.formattedTaxes),
            _SummaryRow(label: AppStrings.deliveryFeesLabel, value: ctrl.formattedDelivery),
            const Divider(color: AppColors.dividerColor, height: 28),
            _SummaryRow(
              label: AppStrings.totalColon,
              value: ctrl.formattedTotal,
              isBold: true,
            ),
            const SizedBox(height: 8),
            Text(
              '${AppStrings.estimatedDelivery}: ${AppStrings.deliveryTime}',
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 28),

            // ── Métodos de pago ─────────────────────────
            Text(
              AppStrings.paymentMethods,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            _PaymentMethodCard(
              label: AppStrings.creditCard,
              subLabel: '\$388 **** **** 0008',
              icon: '💳',
              isSelected: ctrl.selectedPayment == 'credit',
              onTap: () => ctrl.selectPaymentMethod('credit'),
              isDark: true,
            ),
            const SizedBox(height: 12),
            _PaymentMethodCard(
              label: AppStrings.debitCard,
              subLabel: '\$344 **** *** 0005',
              icon: '🏧',
              isSelected: ctrl.selectedPayment == 'debit',
              onTap: () => ctrl.selectPaymentMethod('debit'),
              isDark: false,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(
                  Icons.check_box_outline_blank,
                  color: AppColors.secondaryText,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  AppStrings.saveCard,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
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
                  AppStrings.totalPrice,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
                Text(
                  ctrl.formattedTotal,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryText,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomButton(
                label: AppStrings.payNow,
                backgroundColor: AppColors.darkButton,
                isLoading: ctrl.isProcessingPayment,
                onPressed: ctrl.processPayment,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.poppins(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
      color: AppColors.primaryText,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  final String label;
  final String subLabel;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _PaymentMethodCard({
    required this.label,
    required this.subLabel,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkButton : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.cardBorder,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowColor, blurRadius: 6),
          ],
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.white : AppColors.primaryText,
                  ),
                ),
                Text(
                  subLabel,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isDark
                        ? AppColors.white.withValues(alpha: 0.6)
                        : AppColors.secondaryText,
                  ),
                ),
              ],
            ),
            const Spacer(),
            if (isSelected)
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: AppColors.white, size: 16),
              )
            else
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.dividerColor, width: 2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}