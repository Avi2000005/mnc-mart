import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_nav_bar.dart';
import '../about_us/about_us_screen.dart';

// Helper base class to avoid code duplication across Info screens
class BaseInfoScreen extends StatelessWidget {
  final String title;
  final Widget content;

  const BaseInfoScreen({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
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
                      constraints: const BoxConstraints(maxWidth: 900),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
                      child: Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.borderLight),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.inter(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: 60,
                              height: 3,
                              color: AppColors.brandBlue,
                            ),
                            const SizedBox(height: 28),
                            content,
                          ],
                        ),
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
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const AboutUsScreen()),
                            );
                          } else if (link == 'Terms & Conditions') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const TermsScreen()),
                            );
                          } else if (link == 'Privacy & Policy') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const PrivacyScreen()),
                            );
                          } else if (link == 'Refunds') {
                            Navigator.pushReplacement(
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

// ─── Screen 1: Terms & Conditions ───
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseInfoScreen(
      title: 'Terms & Conditions',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'By using this website, you agree to these Terms along with our Privacy Policy, Refund Policy, Shipping & Delivery Policy (collectively "Agreements").',
            style: GoogleFonts.inter(fontSize: 13.5, color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('1. Products'),
          _buildParagraph('MNC Mart is an Indian online retailer dealing in:'),
          _buildBullets(['Refrigerator', 'TV', 'Washing Machine', 'Air Conditioner etc.']),
          _buildParagraph(
              'We sell only 100% genuine, brand-new, and authorized products sourced from verified distributors and brands. We do not sell refurbished, used, or counterfeit goods.'),
          const SizedBox(height: 20),
          _buildSectionTitle('2. Purchases & Payments'),
          _buildBullets([
            'All prices are listed in applicable currency and may include/exclude taxes',
            'Payments are processed securely via third-party payment gateways'
          ]),
          const SizedBox(height: 12),
          Text(
            'Payment Methods:',
            style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
          _buildBullets(['UPI', 'Debit Card', 'Credit Card', 'Net Banking', 'Cash on Delivery']),
          const SizedBox(height: 20),
          _buildSectionTitle('3. Orders & Cancellations'),
          _buildParagraph('We reserve the right to accept or cancel any order. Orders may be canceled due to:'),
          _buildBullets(['Product unavailability', 'Payment issues', 'Suspicious activity']),
          _buildParagraph('Customers may request cancellation within a limited time window.'),
          const SizedBox(height: 20),
          _buildSectionTitle('4. Intellectual Property (Content Policy)'),
          _buildParagraph('All content on this website, including:'),
          _buildBullets(['Text, images, graphics', 'Logos, icons, videos', 'Product descriptions and website design']),
          _buildParagraph('is the property of the MNC MART and protected by copyright laws. You may NOT:'),
          _buildBullets(['Copy, reproduce, or distribute content without permission', 'Use our brand name or visuals for commercial purposes']),
          const SizedBox(height: 20),
          _buildSectionTitle('5. Warranty'),
          _buildBullets([
            'Products may include manufacturer warranty, depending on the brand',
            'Customers are advised to keep the invoice for any warranty or service claims'
          ]),
          const SizedBox(height: 20),
          _buildSectionTitle('6. Contact Information'),
          _buildParagraph('For any questions:'),
          _buildBullets(['Email: support@mncmart.com', 'Phone: +91 9592979297']),
        ],
      ),
    );
  }
}

// ─── Screen 2: Privacy Policy ───
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseInfoScreen(
      title: 'Privacy Policy',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to our website. Your privacy and trust are important to us. This policy explains how we collect, use, and protect your personal information, and how website content is managed. By using our website, you agree to the practices described in this policy.',
            style: GoogleFonts.inter(fontSize: 13.5, color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('2. Information We Collect'),
          _buildParagraph('We may collect the following types of information:'),
          _buildBullets([
            'Personal Information: Name, email address, phone number, shipping/billing address',
            'Payment Information: Card details or payment method processed securely'
          ]),
          const SizedBox(height: 20),
          _buildSectionTitle('3. How We Use Your Information'),
          _buildParagraph('We use your data to:'),
          _buildBullets(['Process and deliver orders', 'Provide customer support', 'Send order updates and promotional offers', 'Prevent fraud and ensure security']),
          const SizedBox(height: 20),
          _buildSectionTitle('4. Data Retention & Security'),
          _buildParagraph('We retain personal information only for as long as necessary to:'),
          _buildBullets(['Complete transactions', 'Provide customer service', 'Comply with legal requirements']),
          const SizedBox(height: 20),
          _buildSectionTitle('5. Cookies'),
          _buildParagraph('Our website uses cookies and similar technologies to improve the user experience. Cookies may be used to:'),
          _buildBullets(['Enhance browsing experience', 'Remember user preferences', 'Analyze website traffic']),
          const SizedBox(height: 20),
          _buildSectionTitle('6. User Rights'),
          _buildParagraph('You have the right to:'),
          _buildBullets(['Access your personal data', 'Request correction or deletion', 'Opt-out of marketing communications']),
          const SizedBox(height: 20),
          _buildSectionTitle('7. Content Policy'),
          _buildParagraph('All content on this website (including text, images, logos, product descriptions) is:'),
          _buildBullets(['Owned by or licensed to us', 'Protected under copyright laws', 'Not allowed to be copied, reproduced, or reused without permission']),
          const SizedBox(height: 20),
          _buildSectionTitle('8. Policy Updates'),
          _buildParagraph('We may update this policy from time to time. Changes will be posted on this page.'),
          const SizedBox(height: 20),
          _buildSectionTitle('10. Contact Us'),
          _buildParagraph('If you have any questions regarding this policy, contact us:'),
          _buildBullets(['Email: support@mncmart.com', 'Phone: +91 9592979297']),
        ],
      ),
    );
  }
}

// ─── Screen 3: Refunds & Returns Policy ───
class RefundsScreen extends StatelessWidget {
  const RefundsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseInfoScreen(
      title: 'Refunds & Returns Policy',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('1. Introduction'),
          _buildParagraph(
              'At MNC Mart, we strive to ensure our customers are fully satisfied with their purchases. However, if you are not completely happy with your order, please review our Refund & Return Policy below.'),
          const SizedBox(height: 20),
          _buildSectionTitle('2. Returns & Replacements'),
          _buildParagraph('We offer replacement for products that are damaged, defective, or incorrect at the time of delivery.'),
          const SizedBox(height: 20),
          _buildSectionTitle('3. Non-Returnable Items'),
          _buildParagraph('The following items are not eligible for return:'),
          _buildBullets(['Perishable goods', 'Personal care items (if opened)', 'Customized or made-to-order products', 'Clearance or sale items (unless defective)']),
          const SizedBox(height: 20),
          _buildSectionTitle('4. Return Process'),
          _buildParagraph('To initiate a return:'),
          _buildBullets([
            'Contact our support team at support@mncmart.com',
            'Provide order ID and reason for return',
            'Share images (if product is damaged/defective)',
            'Our team will approve and guide the return process'
          ]),
          const SizedBox(height: 20),
          _buildSectionTitle('5. Refund Policy'),
          _buildParagraph('Once your return is received and inspected:'),
          _buildBullets([
            'Refund will be processed within 5–10 business days',
            'Refund will be credited to: Original payment method OR Store wallet (if applicable)'
          ]),
          const SizedBox(height: 20),
          _buildSectionTitle('6. Replacement Policy'),
          _buildParagraph('We offer replacement in cases of:'),
          _buildBullets(['Damaged product', 'Wrong product delivered', 'Manufacturing defects']),
          _buildParagraph('Replacement will be shipped after verification.'),
          const SizedBox(height: 20),
          _buildSectionTitle('7. Cancellation Policy'),
          _buildBullets(['Orders can be canceled before dispatch', 'Once shipped, cancellation may not be possible']),
          const SizedBox(height: 20),
          _buildSectionTitle('8. Contact Us'),
          _buildParagraph('For any questions or support:'),
          _buildBullets(['Email: support@mncmart.com', 'Phone: +91 9592979297']),
        ],
      ),
    );
  }
}

// ─── Helpers for typesetting ───

Widget _buildSectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: GoogleFonts.inter(fontSize: 14.5, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
    ),
  );
}

Widget _buildParagraph(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: GoogleFonts.inter(fontSize: 13.5, color: AppColors.textMuted, height: 1.5),
    ),
  );
}

Widget _buildBullets(List<String> items) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12, left: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Icons.brightness_1, size: 5, color: AppColors.textMuted),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item,
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted, height: 1.4),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ),
  );
}
