import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/delivery_controller.dart';
import '../widgets/spicy_slider.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/custom_button.dart';
import 'customize_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<DeliveryController>();
    final product = ctrl.selectedProduct!;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 280,
          backgroundColor: AppColors.lightBackground,
          leading: GestureDetector(onTap: () => Navigator.of(context).pop(),
            child: const Padding(padding: EdgeInsets.all(8),
              child: CircleAvatar(backgroundColor: AppColors.white,
                child: Icon(Icons.arrow_back_ios_new, color: AppColors.primaryText, size: 18)))),
          actions: [Padding(padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(backgroundColor: AppColors.white,
              child: const Icon(Icons.search, color: AppColors.primaryText)))],
          flexibleSpace: FlexibleSpaceBar(background: Container(
            color: AppColors.lightBackground,
            child: Center(child: Text(product.imageUrl, style: const TextStyle(fontSize: 130))))),
        ),
        SliverToBoxAdapter(child: Container(
          decoration: const BoxDecoration(color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(product.name, style: GoogleFonts.poppins(
              fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primaryText)),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.star, color: AppColors.starColor, size: 16),
              const SizedBox(width: 4),
              Text('${product.formattedRating}  ·  ${product.deliveryTime}${AppStrings.minsSuffix}',
                style: GoogleFonts.poppins(fontSize: 13, color: AppColors.primaryText)),
            ]),
            const SizedBox(height: 16),
            Text(AppStrings.description, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(product.description, style: GoogleFonts.poppins(
              fontSize: 12, color: AppColors.secondaryText, height: 1.7)),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: SpicySlider(value: ctrl.spicyLevel, onChanged: ctrl.updateSpicyLevel)),
              const SizedBox(width: 24),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(AppStrings.portion, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                QuantitySelector(quantity: ctrl.quantity,
                  onIncrement: ctrl.incrementQuantity, onDecrement: ctrl.decrementQuantity),
              ]),
            ]),
          ]),
        )),
      ]),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(color: AppColors.white,
          boxShadow: [BoxShadow(color: Color(0x1A000000), blurRadius: 10, offset: Offset(0,-3))]),
        child: Row(children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
            child: Text(product.formattedPrice, style: GoogleFonts.poppins(
              fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.white))),
          const SizedBox(width: 16),
          Expanded(child: CustomButton(label: AppStrings.orderNow, backgroundColor: AppColors.darkButton,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CustomizeScreen())))),
        ]),
      ),
    );
  }
}