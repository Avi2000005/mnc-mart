import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';
import '../providers/user_provider.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppHeader extends StatefulWidget {
  final String? selectedCategory;
  final Function(String)? onSearch;

  const AppHeader({super.key, this.selectedCategory, this.onSearch});

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.headerBg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Logo
            _buildLogo(),
            const SizedBox(width: 12),
            // Search Bar
            Expanded(child: _buildSearchBar(context)),
            const SizedBox(width: 12),
            // Right actions
            _buildActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.1),
          ),
          child: const Icon(Icons.shopping_basket_rounded, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'MNC',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 1.5,
                height: 1.0,
              ),
            ),
            Text(
              'MART',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
                letterSpacing: 1.2,
                height: 1.0,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search for products...',
                hintStyle: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                isDense: true,
              ),
              onSubmitted: widget.onSearch,
            ),
          ),
          GestureDetector(
            onTap: () {
              if (widget.onSearch != null) {
                widget.onSearch!(_searchController.text);
              }
            },
            child: Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: const BoxDecoration(
                color: AppColors.brandBlue,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(6),
                  bottomRight: Radius.circular(6),
                ),
              ),
              child: const Center(
                child: Icon(Icons.search, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final user = Provider.of<UserProvider>(context);
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        return Row(
          children: [
            // Account
            GestureDetector(
              onTap: () {
                if (user.isLoggedIn) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person_outline, color: Colors.white, size: 22),
                  Text(
                    user.isLoggedIn ? 'Welcome\n${user.userName}' : 'Login',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(fontSize: 9.5, color: Colors.white, fontWeight: user.isLoggedIn ? FontWeight.bold : FontWeight.normal, height: 1.1),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Cart
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
              child: badges.Badge(
                showBadge: cart.itemCount > 0,
                badgeContent: Text(
                  cart.itemCount.toString(),
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                badgeStyle: const badges.BadgeStyle(
                  badgeColor: AppColors.dangerRed,
                  padding: EdgeInsets.all(4),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 22),
                    Text(
                      'Cart',
                      style: GoogleFonts.inter(fontSize: 10, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
