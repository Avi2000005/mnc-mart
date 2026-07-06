import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/app_theme.dart';
import '../../data/mock_data.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_nav_bar.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_title.dart';
import '../../models/category.dart';
import '../product_listing/product_listing_screen.dart';
import '../auth/dealer_register_screen.dart';
import '../about_us/about_us_screen.dart';
import '../info/info_screens.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bannerIndex = 0;
  String _selectedBrand = 'Hyundai';
  final CarouselSliderController _bannerController = CarouselSliderController();

  final List<Map<String, dynamic>> _bannerData = [
    {
      'imageUrl': 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=1200&h=450&fit=crop',
      'title': 'UPGRADE YOUR HOME\nTO THE NEXT LEVEL',
      'subtitle': 'Premium Home Appliances',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=1200&h=450&fit=crop',
      'title': 'EXPERIENCE\nCINEMA AT HOME',
      'subtitle': 'Smart TVs Starting ₹8,999',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=1200&h=450&fit=crop',
      'title': 'KEEP IT COOL\nALL YEAR ROUND',
      'subtitle': 'Refrigerators & Air Conditioners',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      body: CustomScrollView(
        slivers: [
          // Sticky Header
          SliverAppBar(
            pinned: true,
            floating: false,
            snap: false,
            toolbarHeight: 0,
            collapsedHeight: 0,
            expandedHeight: 0,
            backgroundColor: AppColors.headerBg,
            flexibleSpace: const SizedBox.shrink(),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppHeader(),
                const CategoryNavBar(),
                _buildFlagStrip(),
                _buildHeroBanner(),
                const SizedBox(height: 20),
                _buildValueProps(),
                const SizedBox(height: 20),
                _buildTodaysDeals(),
                const SizedBox(height: 20),
                _buildShopByBrand(),
                const SizedBox(height: 20),
                _buildShopByCategories(),
                const SizedBox(height: 20),
                _buildBestSellers(),
                const SizedBox(height: 20),
                _buildLatestProducts(),
                const SizedBox(height: 20),
                _buildAllProducts(),
                const SizedBox(height: 20),
                _buildTVCategories(),
                const SizedBox(height: 20),
                _buildTwoColPromo(),
                const SizedBox(height: 20),
                _buildWideSpotlightBanner(),
                const SizedBox(height: 20),
                _buildProductsByBrands(),
                const SizedBox(height: 20),
                _buildPromoSection(),
                const SizedBox(height: 20),
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Flag Strip ──────────────────────────────────────────────────────────────
  Widget _buildFlagStrip() {
    final flags = ['🇮🇳', '🇨🇳', '🇺🇸', '🇫🇷', '🇮🇹', '🇷🇺', '🇯🇵', '🇰🇷'];
    return Container(
      color: const Color(0xFF1E2D3D),
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: flags.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          return Container(
            width: 58,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
            ),
            child: Center(
              child: Text(flags[i], style: const TextStyle(fontSize: 22)),
            ),
          );
        },
      ),
    );
  }

  // ─── Hero Banner ─────────────────────────────────────────────────────────────
  Widget _buildHeroBanner() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          carouselController: _bannerController,
          options: CarouselOptions(
            height: 220,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayCurve: Curves.easeInOut,
            onPageChanged: (index, _) => setState(() => _bannerIndex = index),
          ),
          items: _bannerData.map((banner) {
            return Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl: banner['imageUrl'],
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    color: const Color(0xFFB8E0F7),
                    child: const Center(child: CircularProgressIndicator(color: AppColors.brandBlue)),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: const Color(0xFFB8E0F7),
                    child: const Icon(Icons.image, size: 60, color: Colors.white54),
                  ),
                ),
                // Gradient overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                // Banner text
                Positioned(
                  right: 20,
                  bottom: 30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        banner['title'],
                        textAlign: TextAlign.right,
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black38, blurRadius: 8)],
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // FIX 1: Shop Now button now navigates to product listing
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProductListingScreen(category: 'All'),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.brandBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Shop Now',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
        Positioned(
          bottom: 10,
          child: AnimatedSmoothIndicator(
            activeIndex: _bannerIndex,
            count: _bannerData.length,
            effect: const ExpandingDotsEffect(
              dotHeight: 6,
              dotWidth: 6,
              activeDotColor: Colors.white,
              dotColor: Colors.white54,
            ),
          ),
        ),
      ],
    );
  }

  // ─── Two-Column Promo Cards ──────────────────────────────────────────────────
  // Matches the screenshot: VG Washing Machine + JVC AC cards side by side
  Widget _buildTwoColPromo() {
    final promoItems = [
      {
        'brand': 'VG',
        'title': '9 Kg Semi Automatic\nTop Load Washing Machine',
        'imageUrl': 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
        'category': 'Washing Machine',
        'gradientStart': const Color(0xFFB8E0F7),
        'gradientEnd': const Color(0xFF7EC8E3),
      },
      {
        'brand': 'JVC',
        'title': '1.5 Ton 3 Star Split Inverter\n5-in-1 Convertible air conditioner',
        'imageUrl': 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400',
        'category': 'Air Conditioner',
        'gradientStart': const Color(0xFFB8E0F7),
        'gradientEnd': const Color(0xFF7EC8E3),
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: promoItems.map((item) {
          final isFirst = item == promoItems.first;
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: isFirst ? 8 : 0, left: isFirst ? 0 : 8),
              height: 260,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    item['gradientStart'] as Color,
                    item['gradientEnd'] as Color,
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 3))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 12),
                  // Brand badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item['brand'] as String,
                      style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      item['title'] as String,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textPrimary, height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Product image
                  Expanded(
                    child: CachedNetworkImage(
                      imageUrl: item['imageUrl'] as String,
                      fit: BoxFit.contain,
                      placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.brandBlue)),
                      errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, size: 50, color: AppColors.textMuted),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Shop Now button
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductListingScreen(category: item['category'] as String),
                      ),
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 9),
                      decoration: BoxDecoration(
                        color: AppColors.brandBlue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Shop Now',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Wide Spotlight Banner ───────────────────────────────────────────────────
  // Matches the screenshot: Hyundai refrigerator banner with images on both sides
  Widget _buildWideSpotlightBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 180,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFB8E0F7), Color(0xFF7EC8E3)],
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Left product image
          Positioned(
            left: -20,
            top: 0,
            bottom: 0,
            child: CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=300',
              width: 160,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => const SizedBox(),
            ),
          ),
          // Right product image (mirrored effect)
          Positioned(
            right: -20,
            top: 0,
            bottom: 0,
            child: CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=300',
              width: 160,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => const SizedBox(),
            ),
          ),
          // Centre content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Brand badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'HYUNDAI',
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '175 L Direct Cool\nSingle Door Refrigerator',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.textPrimary, height: 1.3),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProductListingScreen(category: 'Refrigerator'),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.brandBlue,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      'SHOP NOW',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Value Props ─────────────────────────────────────────────────────────────
  Widget _buildValueProps() {
    final props = [
      {'icon': Icons.local_shipping_outlined, 'title': 'Free Delivery', 'sub': 'On orders above ₹999'},
      {'icon': Icons.verified_user_outlined, 'title': '1 Year Warranty', 'sub': 'On all products'},
      {'icon': Icons.currency_rupee, 'title': 'Best Prices', 'sub': 'Guaranteed lowest'},
      {'icon': Icons.headset_mic_outlined, 'title': '24/7 Support', 'sub': '+91 9592979297'},
    ];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: props.map((prop) {
          return Expanded(
            child: Column(
              children: [
                Icon(prop['icon'] as IconData, color: AppColors.brandBlue, size: 26),
                const SizedBox(height: 4),
                Text(
                  prop['title'] as String,
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                  textAlign: TextAlign.center,
                ),
                Text(
                  prop['sub'] as String,
                  style: GoogleFonts.inter(fontSize: 9, color: AppColors.textMuted),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Today's Deals ────────────────────────────────────────────────────────────
  Widget _buildTodaysDeals() {
    final products = MockData.getFeaturedProducts();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // FIX 2: View All button now navigates to product listing
        SectionTitle(
          title: "Today's Deals",
          actionLabel: 'View All',
          onActionTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductListingScreen(category: 'All'),
            ),
          ),
        ),
        SizedBox(
          height: 340,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => SizedBox(
              width: 180,
              child: ProductCard(product: products[i], compact: true),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Shop By Brand ────────────────────────────────────────────────────────────
  Widget _buildShopByBrand() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.brandGradientStart, AppColors.brandGradientEnd],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          Text(
            'SHOP BY BRAND',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: MockData.brands.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final brand = MockData.brands[i];
                return GestureDetector(
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: ClipOval(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: CachedNetworkImage(
                              imageUrl: brand.logoUrl,
                              fit: BoxFit.contain,
                              placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                              errorWidget: (_, __, ___) => Center(
                                child: Text(
                                  brand.name,
                                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ─── Shop By Categories ────────────────────────────────────────────────────────
  Widget _buildShopByCategories() {
    final categories = MockData.categories;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Shop By Categories'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.6,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: categories.length,
          itemBuilder: (context, i) => _buildCategoryCard(context, categories[i]),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(BuildContext context, Category category) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductListingScreen(category: category.name)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: category.imageUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: AppColors.brandGradientStart),
              errorWidget: (_, __, ___) => Container(color: AppColors.brandGradientStart),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${category.productCount} products',
                    style: GoogleFonts.inter(fontSize: 10, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Best Sellers ────────────────────────────────────────────────────────────
  Widget _buildBestSellers() {
    final products = MockData.getBestSellers();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Best Sellers',
          actionLabel: 'View All',
          onActionTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductListingScreen(category: 'All'),
            ),
          ),
        ),
        SizedBox(
          height: 340,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => SizedBox(
              width: 180,
              child: ProductCard(product: products[i], compact: true),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Latest Products ────────────────────────────────────────────────────────
  // FIX 6: Changed from grid to horizontal scroll list
  Widget _buildLatestProducts() {
    final products = MockData.getLatestProducts();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Latest Products',
          actionLabel: 'View All',
          onActionTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductListingScreen(category: 'All'),
            ),
          ),
        ),
        SizedBox(
          height: 340,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => SizedBox(
              width: 180,
              child: ProductCard(product: products[i], compact: true),
            ),
          ),
        ),
      ],
    );
  }

  // ─── TV Categories Section ──────────────────────────────────────────────────
  // FIX 8: New TV Categories section matching the screenshot
  Widget _buildTVCategories() {
    final tvProducts = MockData.getProductsByCategory('TV');
    if (tvProducts.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'TV Categories'),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: tvProducts.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final p = tvProducts[i];
              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProductListingScreen(category: 'TV'),
                  ),
                ),
                child: Container(
                  width: 220,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFB8E0F7), Color(0xFF80C5E8)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 3)),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        bottom: 0,
                        top: 0,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: p.imageUrl,
                            width: 120,
                            fit: BoxFit.cover,
                            errorWidget: (_, __, ___) => const SizedBox(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.brandBlue,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                p.brand,
                                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              p.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.3),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: AppColors.brandBlue,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Shop Now',
                                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── Products By Brands ─────────────────────────────────────────────────────
  // FIX 8: New Products By Brands section matching the screenshot
  Widget _buildProductsByBrands() {
    final brands = MockData.brands.map((b) => b.name).toList();
    return Container(
      color: const Color(0xFFB8E0F7),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'PRODUCTS BY BRANDS',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product cards
              Expanded(
                flex: 3,
                child: SizedBox(
                  height: 320,
                  child: Builder(
                    builder: (context) {
                      final brandProducts = MockData.getProductsByBrand(_selectedBrand);
                      if (brandProducts.isEmpty) {
                        return Center(
                          child: Text('No products', style: GoogleFonts.inter(color: AppColors.textMuted)),
                        );
                      }
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: brandProducts.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, i) => SizedBox(
                          width: 160,
                          child: ProductCard(product: brandProducts[i], compact: true),
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Brand selector
              SizedBox(
                width: 110,
                child: Column(
                  children: brands.map((brand) {
                    final isSelected = brand == _selectedBrand;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedBrand = brand),
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 8, right: 12),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.brandBlue : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2)),
                          ],
                        ),
                        child: Text(
                          brand,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── All Products ───────────────────────────────────────────────────────────
  // FIX 7: All products grid below latest products
  Widget _buildAllProducts() {
    final products = MockData.products;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'All Products',
          actionLabel: 'View All',
          onActionTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductListingScreen(category: 'All'),
            ),
          ),
        ),
        SizedBox(
          height: 340,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => SizedBox(
              width: 180,
              child: ProductCard(product: products[i], compact: true),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Promo Banner Section ────────────────────────────────────────────────────
  // FIX 5: Dealer Registration now navigates to RegisterScreen
  Widget _buildPromoSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF0D6EFD), Color(0xFF0A58CA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Dealer Registration',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Join our dealer network & get exclusive benefits',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DealerRegisterScreen()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Register Now',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.brandBlue),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.store_mall_directory_outlined, color: Colors.white54, size: 60),
        ],
      ),
    );
  }

  // ─── Footer ─────────────────────────────────────────────────────────────────
  // ─── Footer ─────────────────────────────────────────────────────────────────
  Widget _buildFooter() {
    return Container(
      color: AppColors.headerBg,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 40,
            runSpacing: 30,
            children: [
              // Column 1: Logo & Contact info
              SizedBox(
                width: 250,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                          child: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'M N C',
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
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Icon(Icons.smartphone_outlined, color: Colors.white70, size: 18),
                        const SizedBox(width: 10),
                        Text(
                          '+91 9592979297',
                          style: GoogleFonts.inter(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.mail_outline_rounded, color: Colors.white70, size: 18),
                        const SizedBox(width: 10),
                        Text(
                          'support@mncmart.com',
                          style: GoogleFonts.inter(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Column 2: Information
              SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Information',
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...['About Us', 'Terms & Conditions', 'Privacy & Policy', 'Refunds'].map((link) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () {
                            if (link == 'About Us') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const AboutUsScreen()),
                              );
                            } else if (link == 'Terms & Conditions') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const TermsScreen()),
                              );
                            } else if (link == 'Privacy & Policy') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const PrivacyScreen()),
                              );
                            } else if (link == 'Refunds') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const RefundsScreen()),
                              );
                            }
                          },
                          child: Text(
                            link,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.white60,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              // Column 3: Let's keep in touch & payments
              SizedBox(
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Let's keep in touch",
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Enter your email below to be the first to know about new collections and product launches.',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.white54,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        _buildPaymentIcon(
                          Text(
                            'VISA',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF1A1F71),
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        _buildPaymentIcon(
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 12,
                                height: 12,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEB001B),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Transform.translate(
                                offset: const Offset(-4, 0),
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF79E1B).withValues(alpha: 0.8),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _buildPaymentIcon(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                            color: const Color(0xFF0170C2),
                            child: Text(
                              'AMEX',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 6,
                              ),
                            ),
                          ),
                        ),
                        _buildPaymentIcon(
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF111111),
                              ),
                              children: [
                                const TextSpan(text: 'DISC'),
                                TextSpan(
                                  text: 'OVER',
                                  style: GoogleFonts.inter(color: const Color(0xFFFF6000), fontWeight: FontWeight.w800),
                                ),
                              ],
                            ),
                          ),
                        ),
                        _buildPaymentIcon(
                          Text(
                            'PayPal',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF003087),
                              fontWeight: FontWeight.w900,
                              fontSize: 9,
                              fontStyle: FontStyle.italic,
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
          const SizedBox(height: 24),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 20),
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12, color: Colors.white38),
                children: [
                  const TextSpan(text: 'Copyright © 2026 MNC Mart | All Rights Reserved. | Developed by '),
                  TextSpan(
                    text: 'Renvora Technologies Pvt Ltd',
                    style: GoogleFonts.inter(
                      color: AppColors.accentAmber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentIcon(Widget child) {
    return Container(
      width: 46,
      height: 28,
      margin: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(child: child),
    );
  }
}
