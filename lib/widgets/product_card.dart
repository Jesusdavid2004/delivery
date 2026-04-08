import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../theme/app_colors.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const ProductCard({
    super.key, required this.product,
    required this.onTap, required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: AppColors.shadowColor, blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(height: 120, width: double.infinity,
              color: AppColors.lightBackground,
              child: Center(child: Text(product.imageUrl, style: const TextStyle(fontSize: 60)))),
          ),
          Padding(padding: const EdgeInsets.all(10), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Row(children: [
                const Icon(Icons.star, color: AppColors.starColor, size: 14),
                const SizedBox(width: 2),
                Text(product.formattedRating,
                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.primaryText)),
                const Spacer(),
                GestureDetector(onTap: onFavorite, child: Icon(
                  product.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: product.isFavorite ? AppColors.primary : AppColors.secondaryText,
                  size: 18)),
              ]),
            ],
          )),
        ]),
      ),
    );
  }
}