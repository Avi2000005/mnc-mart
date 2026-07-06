import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/user_provider.dart';
import '../screens/product_listing/product_listing_screen.dart';
import '../screens/auth/dealer_register_screen.dart';


class CategoryNavBar extends StatelessWidget {
  final String? activeCategory;

  const CategoryNavBar({super.key, this.activeCategory});

  static const List<Map<String, dynamic>> navItems = [
    {'label': 'Air Conditioner', 'hasDropdown': true},
    {'label': 'Air Cooler', 'hasDropdown': true},
    {'label': 'Refrigerator', 'hasDropdown': false},
    {'label': 'Small Home Appliances', 'hasDropdown': false},
    {'label': 'TV', 'hasDropdown': true},
    {'label': 'Washing Machine', 'hasDropdown': true},
    {'label': 'Dealer Registration', 'hasDropdown': false},
  ];

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);
    final items = List<Map<String, dynamic>>.from(navItems);
    if (user.isLoggedIn) {
      items.add({'label': 'Sign Out', 'hasDropdown': false});
    }

    return Container(
      color: AppColors.categoryBarBg,
      height: 44,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            ...items.map((item) => _buildNavItem(context, item)),
            const SizedBox(width: 12),
            _buildTodaysDeal(),
          ],
        ),
      ),
    );
  }

  List<String> _getDropdownOptions(String label) {
    switch (label) {
      case 'TV':
        return ['100"', '32"', '43"', '50"', '55"', '65"'];
      case 'Air Conditioner':
        return ['1 Ton', '1.5 Ton', '2 Ton'];
      case 'Air Cooler':
        return ['120 Liters', '150 Liters', '20 Liters', '45 Liters', '60 Liters', '90 Liters'];
      case 'Washing Machine':
        return [
          '10Kg/5Kg',
          '12Kg/6Kg',
          '14Kg/6Kg',
          '6.5Kg',
          '7.5Kg',
          '7.7Kg/5Kg',
          '7Kg/4.5Kg',
          '8.5Kg/5Kg',
          '8Kg',
          '9.5Kg/5.5Kg'
        ];
      default:
        return [];
    }
  }

  Widget _buildNavItem(BuildContext context, Map<String, dynamic> item) {
    final label = item['label'] as String;
    final hasDropdown = item['hasDropdown'] as bool;
    final isActive = activeCategory == label;

    if (hasDropdown) {
      final dropdownOptions = _getDropdownOptions(label);
      return PopupMenuButton<String>(
        color: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        offset: const Offset(0, 36),
        onSelected: (val) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductListingScreen(category: label, filterOption: val),
            ),
          );
        },
        itemBuilder: (context) {
          return dropdownOptions.map((option) {
            return PopupMenuItem<String>(
              value: option,
              height: 38,
              child: SizedBox(
                width: 130,
                child: Text(
                  option,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            );
          }).toList();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
          decoration: isActive
              ? BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.brandBlue, width: 2),
                  ),
                )
              : null,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 3),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 14),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        if (label == 'Sign Out') {
          Provider.of<UserProvider>(context, listen: false).logout();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Successfully signed out!', style: GoogleFonts.inter()),
              backgroundColor: AppColors.successGreen,
              behavior: SnackBarBehavior.floating,
            ),
          );
        } else if (label == 'Dealer Registration') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DealerRegisterScreen()),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductListingScreen(category: label),
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
        decoration: isActive
            ? BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.brandBlue, width: 2),
                ),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodaysDeal() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(
            "Today's Deal",
            style: GoogleFonts.inter(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.dangerRed,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              'HOT',
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
