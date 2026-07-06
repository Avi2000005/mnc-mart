import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../data/mock_data.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/app_header.dart';
import '../../widgets/product_card.dart';


class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _imageIndex = 0;
  int _quantity = 1;
  final CarouselSliderController _imgController = CarouselSliderController();

  // Marketing banners shown below the specification section
  final List<Map<String, String>> _marketingBanners = [
    {
      'title': 'Enter a new world of\nsound with Dolby Audio',
      'imageUrl': 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=800',
    },
    {
      'title': 'Crystal Clear 4K\nUltra HD Display',
      'imageUrl': 'https://images.unsplash.com/photo-1461151304267-38535e780c79?w=800',
    },
    {
      'title': 'Smart Home Ready\nVoice Control Built-in',
      'imageUrl': 'https://images.unsplash.com/photo-1601944179066-29786cb9d32a?w=800',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final related = MockData.getRelatedProducts(product);
    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      bottomNavigationBar: _buildBottomBar(context, product),
      body: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImageGallery(product),
                  _buildProductInfo(product),
                  _buildQuantityAndDelivery(context, product),
                  _buildOffers(),
                  _buildDetailsSection(product),
                  _buildFullSpecification(product),
                  _buildMarketingBanner(),
                  if (related.isNotEmpty) _buildRelatedProducts(related),
                  _buildCustomerReviews(product),
                  _buildDetailFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Image Gallery ──────────────────────────────────────────────────────────
  Widget _buildImageGallery(Product product) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Stack(
            children: [
              CarouselSlider(
                carouselController: _imgController,
                options: CarouselOptions(
                  height: 280,
                  viewportFraction: 1.0,
                  onPageChanged: (i, _) => setState(() => _imageIndex = i),
                ),
                items: product.imageUrls.map((url) {
                  return CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.contain,
                    placeholder: (_, __) => Container(
                      color: const Color(0xFFF5F8FA),
                      child: const Center(child: CircularProgressIndicator(color: AppColors.brandBlue)),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: const Color(0xFFF5F8FA),
                      child: const Icon(Icons.image_not_supported_outlined, size: 60, color: AppColors.textMuted),
                    ),
                  );
                }).toList(),
              ),
              // Back & Home buttons
              Positioned(
                top: 12,
                left: 12,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                        ),
                        child: const Icon(Icons.arrow_back, size: 20, color: AppColors.textPrimary),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                        ),
                        child: const Icon(Icons.home_outlined, size: 20, color: AppColors.brandBlue),
                      ),
                    ),
                  ],
                ),
              ),
              // Discount badge
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.dangerRed,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    product.discountLabel,
                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          // Thumbnail strip
          if (product.imageUrls.length > 1) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 64,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: product.imageUrls.length,
                itemBuilder: (context, i) {
                  final isActive = i == _imageIndex;
                  return GestureDetector(
                    onTap: () => _imgController.animateToPage(i),
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isActive ? AppColors.brandBlue : AppColors.borderLight,
                          width: isActive ? 2 : 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: CachedNetworkImage(
                          imageUrl: product.imageUrls[i],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  // ─── Product Info ────────────────────────────────────────────────────────────
  Widget _buildProductInfo(Product product) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand
          Text(
            product.brand.toUpperCase(),
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.brandBlue, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          // Name
          Text(
            product.name,
            style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.3),
          ),
          const SizedBox(height: 8),
          // Rating
          Row(
            children: [
              RatingBarIndicator(
                rating: product.rating,
                itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.starColor),
                itemCount: 5,
                itemSize: 18,
              ),
              const SizedBox(width: 6),
              Text(
                '${product.rating}',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.starColor),
              ),
              const SizedBox(width: 4),
              Text(
                '(${product.reviewCount} ratings)',
                style: GoogleFonts.inter(fontSize: 12, color: AppColors.brandBlue),
              ),
            ],
          ),
          const Divider(height: 20),
          // Prices
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                product.formattedPrice,
                style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.dangerRed),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MRP: ${product.formattedOriginalPrice}',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textMuted,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  Text(
                    'Save ${product.discountLabel}',
                    style: GoogleFonts.inter(fontSize: 12, color: AppColors.successGreen, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Model
          RichText(
            text: TextSpan(
              style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
              children: [
                const TextSpan(text: 'Model: '),
                TextSpan(
                  text: product.model,
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          // Stock indicator
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: product.inStock ? AppColors.successGreen : AppColors.dangerRed,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                product.inStock ? 'In Stock' : 'Out of Stock',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: product.inStock ? AppColors.successGreen : AppColors.dangerRed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── NEW: Quantity Selector + Delivery Info ──────────────────────────────────
  Widget _buildQuantityAndDelivery(BuildContext context, Product product) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        children: [
          // Quantity + Buy Now row
          Row(
            children: [
              // Quantity selector
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borderLight),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Quantity', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () { if (_quantity > 1) setState(() => _quantity--); },
                      child: const Icon(Icons.remove, size: 16, color: AppColors.textPrimary),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('$_quantity', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _quantity++),
                      child: const Icon(Icons.add, size: 16, color: AppColors.textPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Buy Now
              Expanded(
                child: Consumer<CartProvider>(
                  builder: (context, cart, _) => ElevatedButton(
                    onPressed: () {
                      for (int i = 0; i < _quantity; i++) {
                        cart.addItem(product);
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('$_quantity item(s) added!', style: GoogleFonts.inter()),
                          backgroundColor: AppColors.successGreen,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: Text('Buy Now', style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: Colors.white, fontSize: 14)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Delivery info strip
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.local_shipping_outlined, size: 16, color: AppColors.brandBlue),
                    const SizedBox(width: 8),
                    Text(
                      'Estimated delivery: ',
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
                    ),
                    Text(
                      '3–4 days',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.verified_outlined, size: 16, color: AppColors.successGreen),
                    const SizedBox(width: 8),
                    Text(
                      'Service at ',
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
                    ),
                    Text(
                      'Genuine Warranty Center',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Offers ─────────────────────────────────────────────────────────────────
  Widget _buildOffers() {
    final offers = [
      {'icon': Icons.currency_rupee, 'title': 'Cashback', 'desc': 'Upto ₹329.00 cashback as Amazon Pay Balance when paid via Amazon Pay'},
      {'icon': Icons.percent, 'title': 'No Cost EMI', 'desc': 'Upto ₹494.85 EMI interest savings on ICICI, Axis & other cards'},
      {'icon': Icons.receipt_long_outlined, 'title': 'Partner Offers', 'desc': 'Get GST invoice and save up to 18% on business purchases'},
    ];
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Offers', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          ...offers.map((offer) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF3FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(offer['icon'] as IconData, color: AppColors.brandBlue, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(offer['title'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      Text(offer['desc'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted), maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  // ─── NEW: Details Section (formatted spec highlights) ────────────────────────
  Widget _buildDetailsSection(Product product) {
    final specs = product.specifications.entries.take(8).toList();
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Details', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 10),
          ...specs.map((e) {
            // Highlight certain key specs in blue
            final isHighlighted = e.key.toLowerCase().contains('display') ||
                e.key.toLowerCase().contains('type') ||
                e.key.toLowerCase().contains('resolution');
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(e.key, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                  ),
                  Text(': ', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                  Expanded(
                    child: Text(
                      e.value,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isHighlighted ? AppColors.brandBlue : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─── NEW: Full Specification (two-column: About + spec table) ────────────────
  Widget _buildFullSpecification(Product product) {
    final description = product.description.isNotEmpty
        ? product.description
        : 'Bringing you premium quality and unmatched performance. This ${product.brand} ${product.category} is designed to deliver the best experience with cutting-edge technology and superior build quality.';

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'SPECIFICATION',
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: 1),
            ),
          ),
          const SizedBox(height: 16),
          // Two-column layout: About (left) + Spec table (right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // About This Item
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('About This Item', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderLight),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        description,
                        style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted, height: 1.6),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Spec table
              Expanded(
                flex: 5,
                child: Column(
                  children: product.specifications.entries.toList().asMap().entries.map((entry) {
                    final isEven = entry.key.isEven;
                    final spec = entry.value;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      color: isEven ? const Color(0xFFF8F9FA) : Colors.white,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text(spec.key, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted)),
                          ),
                          Expanded(
                            flex: 6,
                            child: Text(spec.value, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary), textAlign: TextAlign.right),
                          ),
                        ],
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

  // ─── NEW: Marketing Banner Carousel ─────────────────────────────────────────
  Widget _buildMarketingBanner() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 220,
          viewportFraction: 1.0,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 4),
        ),
        items: _marketingBanners.map((banner) {
          return Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: banner['imageUrl']!,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: AppColors.headerBg),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Colors.black.withValues(alpha: 0.65), Colors.transparent],
                  ),
                ),
              ),
              Positioned(
                left: 24,
                bottom: 30,
                child: Text(
                  banner['title']!,
                  style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white, height: 1.3),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ─── NEW: Related Products ───────────────────────────────────────────────────
  Widget _buildRelatedProducts(List<Product> related) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text(
                'Related Products',
                style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 340,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: related.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final p = related[i];
                return SizedBox(
                  width: 180,
                  child: Stack(
                    children: [
                      ProductCard(product: p, compact: true),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.dangerRed,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Limited Time Offer', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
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

  // ─── NEW: Customer Reviews ───────────────────────────────────────────────────
  Widget _buildCustomerReviews(Product product) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'CUSTOMER REVIEWS',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: 0.5),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderLight),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Overall score box
                Container(
                  width: 130,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.brandBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: GoogleFonts.inter(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                      RatingBarIndicator(
                        rating: product.rating,
                        itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: Colors.white),
                        unratedColor: Colors.white38,
                        itemCount: 5,
                        itemSize: 14,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${product.reviewCount} Ratings',
                        style: GoogleFonts.inter(fontSize: 11, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                // Star breakdown bars
                Expanded(
                  child: Column(
                    children: [5, 4, 3, 2, 1].map((star) {
                      // Simulate a distribution based on overall rating
                      double fraction = 0;
                      if (product.reviewCount > 0) {
                        if (star == product.rating.round()) fraction = 0.5;
                        else if (star == product.rating.round() - 1) fraction = 0.25;
                        else if (star == product.rating.round() + 1) fraction = 0.15;
                        else fraction = 0.05;
                      }
                      final count = (fraction * product.reviewCount).round();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Text('$star', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: fraction,
                                  backgroundColor: const Color(0xFFE9ECEF),
                                  color: AppColors.starColor,
                                  minHeight: 8,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 60,
                              child: Text(
                                count > 0 ? '$count Reviews' : '0 Reviews',
                                style: GoogleFonts.inter(fontSize: 10, color: AppColors.textMuted),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── NEW: Detail Footer (4-value strip) ──────────────────────────────────────
  Widget _buildDetailFooter() {
    final items = [
      {'icon': Icons.local_shipping_outlined, 'title': 'Free Shipping', 'sub': 'on order over ₹0.00'},
      {'icon': Icons.headset_mic_outlined, 'title': 'Online Support', 'sub': '24 x 7 available'},
      {'icon': Icons.percent, 'title': 'Affordable Prices', 'sub': 'Get Factory direct price'},
      {'icon': Icons.credit_card_outlined, 'title': 'Flexible Payment', 'sub': 'Pay with multiple credit cards'},
    ];
    return Container(
      color: AppColors.headerBg,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        children: [
          Row(
            children: items.sublist(0, 2).map((item) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item['icon'] as IconData, color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 8),
                    Text(item['title'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                    Text(item['sub'] as String, style: GoogleFonts.inter(fontSize: 11, color: Colors.white54)),
                  ],
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            children: items.sublist(2, 4).map((item) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item['icon'] as IconData, color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 8),
                    Text(item['title'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                    Text(item['sub'] as String, style: GoogleFonts.inter(fontSize: 11, color: Colors.white54)),
                  ],
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  // ─── Bottom Bar ──────────────────────────────────────────────────────────────
  Widget _buildBottomBar(BuildContext context, Product product) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        final inCart = cart.isInCart(product.id);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, -2))],
          ),
          child: Row(
            children: [
              // Buy Now button
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.brandBlue, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    'Buy Now',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: AppColors.brandBlue, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Add to Cart button
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    cart.addItem(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Added to cart!', style: GoogleFonts.inter()),
                        backgroundColor: AppColors.successGreen,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inCart ? AppColors.successGreen : AppColors.brandBlue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(inCart ? Icons.check : Icons.shopping_cart_outlined, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        inCart ? 'In Cart' : 'Add to Cart',
                        style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
