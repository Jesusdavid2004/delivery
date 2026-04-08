import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/product_controller.dart';
import '../controllers/delivery_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/bottom_navbar.dart';
import 'product_detail_screen.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: _buildTab(),
      floatingActionButton: _navIndex == 0
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: AppColors.primary,
              elevation: 4,
              child: const Icon(Icons.add, color: AppColors.white, size: 28),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AppBottomNavbar(
        currentIndex: _navIndex,
        onTabSelected: (i) => setState(() => _navIndex = i),
      ),
    );
  }

  Widget _buildTab() {
    switch (_navIndex) {
      case 0:
        return const _HomeContent();
      case 2:
        return const ChatScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const _HomeContent();
    }
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    final pCtrl = context.watch<ProductController>();
    final dCtrl = context.read<DeliveryController>();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.appName,
                        style: GoogleFonts.pacifico(
                          fontSize: 26,
                          color: AppColors.primaryText,
                        ),
                      ),
                      Text(
                        AppStrings.appTagline,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const CircleAvatar(
                  backgroundColor: AppColors.primary,
                  radius: 22,
                  child: Icon(Icons.person, color: AppColors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Search bar ───────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(23),
                      boxShadow: const [
                        BoxShadow(color: AppColors.shadowColor, blurRadius: 8),
                      ],
                    ),
                    child: TextField(
                      onChanged: pCtrl.search,
                      decoration: InputDecoration(
                        hintText: AppStrings.searchHint,
                        hintStyle: GoogleFonts.poppins(
                          color: AppColors.secondaryText,
                          fontSize: 13,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.secondaryText,
                        ),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.tune, color: AppColors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Categorías ───────────────────────────────
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: pCtrl.categories.length,
              // ✅ FIX: (_, _) en lugar de (_, __)
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = pCtrl.categories[i];
                return CategoryChip(
                  label: cat,
                  isSelected: pCtrl.selectedCategory == cat,
                  onTap: () => pCtrl.selectCategory(cat),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // ── Grid de productos ────────────────────────
          Expanded(
            child: pCtrl.isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.78,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemCount: pCtrl.products.length,
                    itemBuilder: (ctx, i) {
                      final p = pCtrl.products[i];
                      return ProductCard(
                        product: p,
                        onFavorite: () => pCtrl.toggleFavorite(p.id),
                        onTap: () {
                          dCtrl.selectProduct(p);
                          Navigator.of(ctx).push(
                            MaterialPageRoute(
                              builder: (_) => const ProductDetailScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}