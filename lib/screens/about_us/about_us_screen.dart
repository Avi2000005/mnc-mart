import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_nav_bar.dart';
import '../info/info_screens.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      body: Column(
        children: [
          const AppHeader(),
          const CategoryNavBar(),
          _buildFlagsBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ─── Header Section ───
                          _buildAboutHeader(isWide),
                          const SizedBox(height: 40),

                          // ─── Our Core Principles Section ───
                          _buildCorePrinciples(),
                          const SizedBox(height: 40),

                          // ─── Our Business Model Section ───
                          _buildBusinessModel(isWide),
                          const SizedBox(height: 40),

                          // ─── Dual Lists Section (Different & Advantage) ───
                          _buildDualLists(isWide),
                        ],
                      ),
                    ),
                  ),
                  _buildFooterStrip(),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── UI Parts ───

  Widget _buildFlagsBar() {
    final flagUrls = [
      'https://flagcdn.com/w80/in.png',
      'https://flagcdn.com/w80/cn.png',
      'https://flagcdn.com/w80/us.png',
      'https://flagcdn.com/w80/fr.png',
      'https://flagcdn.com/w80/it.png',
      'https://flagcdn.com/w80/ru.png',
      'https://flagcdn.com/w80/jp.png',
      'https://flagcdn.com/w80/kr.png',
    ];

    return Container(
      color: AppColors.headerBg,
      height: 36,
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: flagUrls.map((url) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.network(
                    url,
                    width: 32,
                    height: 20,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => Container(width: 32, height: 20, color: Colors.grey),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutHeader(bool isWide) {
    final leftText = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About MNC Mart',
          style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        Container(
          width: 50,
          height: 3,
          color: AppColors.brandBlue,
        ),
        const SizedBox(height: 24),
        Text(
          'MNC Mart is a leading multi-brand electronics distribution organization engaged in consumer electronics and home appliance products across India.',
          style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.6),
        ),
        const SizedBox(height: 16),
        Text(
          'We are focused on building a strong nationwide retail network through a structured, technology-driven distribution ecosystem. Our mission is to make quality electronics accessible, affordable, and efficiently delivered to every retail counter.',
          style: GoogleFonts.inter(fontSize: 13.5, color: AppColors.textMuted, height: 1.6),
        ),
      ],
    );

    final rightCard = Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Overview',
            style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),
          _buildOverviewRow('Industry:', 'Electronics Distribution'),
          const Divider(height: 20, color: AppColors.borderLight),
          _buildOverviewRow('Model:', 'Direct-to-Retail'),
          const Divider(height: 20, color: AppColors.borderLight),
          _buildOverviewRow('Operations:', 'PAN India'),
        ],
      ),
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: leftText),
          const SizedBox(width: 40),
          Expanded(flex: 2, child: rightCard),
        ],
      );
    } else {
      return Column(
        children: [
          leftText,
          const SizedBox(height: 32),
          rightCard,
        ],
      );
    }
  }

  Widget _buildOverviewRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }

  Widget _buildCorePrinciples() {
    final items = [
      {'title': 'Quality & Reliability', 'desc': 'Ensuring consistent and dependable products.'},
      {'title': 'Transparent Pricing', 'desc': 'Competitive pricing with full clarity.'},
      {'title': 'Dealer Partnerships', 'desc': 'Strong and long-term business relationships.'},
      {'title': 'Technology Enabled', 'desc': 'Efficient operations through digital systems.'},
      {'title': 'Customer Support', 'desc': 'Reliable after-sales and service support.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Core Principles',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: items.map((item) {
            return Container(
              width: 220,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title']!,
                    style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['desc']!,
                    style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.textMuted, height: 1.4),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBusinessModel(bool isWide) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Business Model',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 12),
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(fontSize: 13.5, color: AppColors.textMuted, height: 1.5),
            children: [
              const TextSpan(text: 'MNC Mart operates on a '),
              TextSpan(
                text: 'Direct-to-Retail Distribution Model',
                style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              ),
              const TextSpan(text: ', supplying multi-brand electronics directly to retail stores.'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildModelCard('B2B', 'Retail Distribution Network')),
            const SizedBox(width: 16),
            Expanded(child: _buildModelCard('B2C', 'End Customer Fulfillment Support')),
          ],
        ),
      ],
    );

    return content;
  }

  Widget _buildModelCard(String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildDualLists(bool isWide) {
    final listDiff = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What Makes Us Different',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        _buildBullet('No intermediary layers'),
        _buildBullet('App-based ordering & monitoring system'),
        _buildBullet('Integrated POS-enabled ecosystem'),
        _buildBullet('Real-time sales & performance tracking'),
        _buildBullet('Centralized monitoring from field level to corporate office'),
      ],
    );

    final listAdv = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Advantage',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        _buildBullet('Better pricing structure'),
        _buildBullet('Faster supply chain'),
        _buildBullet('Transparent operations'),
        _buildBullet('Strong dealer support'),
      ],
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: listDiff),
          const SizedBox(width: 40),
          Expanded(child: listAdv),
        ],
      );
    } else {
      return Column(
        children: [
          listDiff,
          const SizedBox(height: 32),
          listAdv,
        ],
      );
    }
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.brightness_1, size: 6, color: AppColors.textMuted),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterStrip() {
    return Container(
      color: AppColors.headerBg,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 32,
        runSpacing: 24,
        children: [
          _buildFooterStripItem(Icons.local_shipping_outlined, 'Free Shipping', 'on order over ₹0.00'),
          _buildFooterStripItem(Icons.headset_mic_outlined, 'Online Support', '24 x 7 available'),
          _buildFooterStripItem(Icons.percent_outlined, 'Affordable Prices', 'Get Factory direct price'),
          _buildFooterStripItem(Icons.credit_card_outlined, 'Flexible Payment', 'Pay with multiple credit cards'),
        ],
      ),
    );
  }

  Widget _buildFooterStripItem(IconData icon, String title, String subtitle) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: GoogleFonts.inter(fontSize: 11, color: Colors.white60),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      color: const Color(0xFF1E2836),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 40,
            runSpacing: 30,
            children: [
              // Logo/Info
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.shopping_cart, color: Colors.white, size: 22),
                      const SizedBox(width: 8),
                      Text(
                        'MNC MART',
                        style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.phone_android, color: Colors.white60, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        '+91 9592979297',
                        style: GoogleFonts.inter(fontSize: 13, color: Colors.white60),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.email_outlined, color: Colors.white60, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'support@mncmart.com',
                        style: GoogleFonts.inter(fontSize: 13, color: Colors.white60),
                      ),
                    ],
                  ),
                ],
              ),

              // Information
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Information',
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  ...['About Us', 'Terms & Conditions', 'Privacy & Policy', 'Refunds'].map((link) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GestureDetector(
                        onTap: () {
                          if (link == 'About Us') {
                            // Already on About Us, do nothing or pop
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
                          style: GoogleFonts.inter(fontSize: 13, color: Colors.white60),
                        ),
                      ),
                    );
                  }),
                ],
              ),

              // Let's Keep in Touch
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Let's keep in touch",
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Enter your email below to be the first to know about new collections\nand product launches.",
                    style: GoogleFonts.inter(fontSize: 12.5, color: Colors.white60, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: ['VISA', 'MasterCard', 'AMEX', 'Discover', 'PayPal'].map((card) {
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          card,
                          style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Divider(color: Colors.white12),
          const SizedBox(height: 16),
          Center(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12, color: Colors.white60),
                children: [
                  const TextSpan(text: 'Copyright © 2026 MNC Mart | All Rights Reserved. | '),
                  TextSpan(
                    text: 'Developed by Renvora Technologies Pvt Ltd',
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: AppColors.accentAmber),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
