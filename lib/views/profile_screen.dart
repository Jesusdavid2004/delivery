import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/user_controller.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<UserController>();
    final user = ctrl.user;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header con gradiente ──────────────────────
            Container(
              width: double.infinity,
              height: 220,
              decoration: const BoxDecoration(
                gradient: AppColors.profileGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(35),
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: AppColors.white,
                              size: 20,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.settings,
                            color: AppColors.white,
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const CircleAvatar(
                      radius: 44,
                      backgroundColor: AppColors.white,
                      child: Icon(
                        Icons.person,
                        size: 52,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Campos del perfil ─────────────────────────
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  _ProfileField(
                    label: AppStrings.nameLabel,
                    value: user.name,
                  ),
                  _ProfileField(
                    label: AppStrings.emailLabel,
                    value: user.email,
                  ),
                  _ProfileField(
                    label: AppStrings.deliveryAddress,
                    value: user.deliveryAddress,
                  ),
                  const _ProfileField(
                    label: AppStrings.passwordLabel,
                    value: '••••••••••',
                  ),
                  const SizedBox(height: 16),
                  const _NavRow(label: AppStrings.paymentDetails),
                  const Divider(color: AppColors.dividerColor),
                  const _NavRow(label: AppStrings.orderHistory),
                  const SizedBox(height: 28),

                  // ── Botones ─────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.editProfile,
                          onPressed: () {},
                          prefixWidget: const Icon(
                            Icons.edit,
                            color: AppColors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.logOut,
                          backgroundColor: AppColors.white,
                          textColor: AppColors.primary,
                          onPressed: ctrl.logOut,
                          prefixWidget: const Icon(
                            Icons.logout,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: AppColors.shadowColor, blurRadius: 4),
              ],
            ),
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  final String label;
  const _NavRow({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: AppColors.secondaryText),
        ],
      ),
    );
  }
}