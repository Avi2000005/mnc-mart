import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_nav_bar.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController(text: 'Gali No 14 Jai Bhavani Nagar N 4 CIDCO');
  final _cityController = TextEditingController(text: 'Chh Sambhajinagar');
  final _stateController = TextEditingController(text: 'Maharashtra');
  final _pinController = TextEditingController(text: '431001');
  final _phoneController = TextEditingController(text: '07058061264');

  String _paymentMethod = 'online'; // 'online' or 'cod'
  bool _isProcessing = false;

  @override
  void dispose() {
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pinController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _placeOrder() async {
    if (_formKey.currentState!.validate()) {
      final cart = Provider.of<CartProvider>(context, listen: false);
      if (cart.items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your cart is empty!')),
        );
        return;
      }

      setState(() => _isProcessing = true);
      await Future.delayed(const Duration(milliseconds: 1500));
      setState(() => _isProcessing = false);

      if (mounted) {
        final user = Provider.of<UserProvider>(context, listen: false);
        
        // Prepare order items
        final orderItems = cart.items.map((item) {
          final p = item.product;
          return OrderItem(
            id: p.id,
            productName: p.name,
            price: p.price,
            quantity: item.quantity,
          );
        }).toList();

        // Create Order
        final order = OrderModel(
          id: 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
          date: '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
          items: orderItems,
          totalAmount: cart.totalAmount,
          status: 'Pending',
        );

        // Add order to user history
        user.addOrder(order);

        // Clear cart
        cart.clear();

        // Success snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Order ${order.id} placed successfully! 🎉', style: GoogleFonts.inter()),
            backgroundColor: AppColors.successGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );

        // Direct user back to Home Screen
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      body: Column(
        children: [
          const AppHeader(),
          const CategoryNavBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Page Header
                        Row(
                          children: [
                            const Icon(Icons.description, color: AppColors.textPrimary, size: 24),
                            const SizedBox(width: 8),
                            Text(
                              'Checkout',
                              style: GoogleFonts.inter(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Split View: Shipping Form (Left) vs Order Summary (Right)
                        isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(flex: 3, child: _buildShippingFormCard(context)),
                                  const SizedBox(width: 24),
                                  Expanded(flex: 2, child: _buildSummaryAndPaymentColumn(cart)),
                                ],
                              )
                            : Column(
                                children: [
                                  _buildShippingFormCard(context),
                                  const SizedBox(height: 24),
                                  _buildSummaryAndPaymentColumn(cart),
                                ],
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          _buildFooterStrip(),
        ],
      ),
    );
  }

  Widget _buildShippingFormCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Blue Header Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.brandBlue,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(7),
                topRight: Radius.circular(7),
              ),
            ),
            child: Text(
              'Shipping Details',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          
          // Form Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFieldLabel('Full Address'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _addressController,
                  style: GoogleFonts.inter(fontSize: 13.5),
                  decoration: const InputDecoration(
                    hintText: 'Street, Area...',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty) ? 'Please enter address' : null,
                ),
                const SizedBox(height: 16),

                _buildFieldRow(
                  _buildFieldColumn('City', 'Enter city', _cityController),
                  _buildFieldColumn('State', 'Enter state', _stateController),
                  context,
                ),
                const SizedBox(height: 16),

                _buildFieldRow(
                  _buildFieldColumn('Pin Code', 'Enter pin code', _pinController, keyboardType: TextInputType.number),
                  _buildFieldColumn('Phone', 'Enter phone number', _phoneController, keyboardType: TextInputType.phone),
                  context,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldRow(Widget left, Widget right, BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 500) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: left),
          const SizedBox(width: 16),
          Expanded(child: right),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          left,
          const SizedBox(height: 16),
          right,
        ],
      );
    }
  }

  Widget _buildFieldColumn(String label, String hint, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.inter(fontSize: 13.5),
          decoration: InputDecoration(
            hintText: hint,
          ),
          validator: (val) => (val == null || val.trim().isEmpty) ? 'Please enter $label' : null,
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildSummaryAndPaymentColumn(CartProvider cart) {
    return Column(
      children: [
        // Order Summary
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Summary',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              // Items List
              ...cart.items.map((item) {
                final p = item.product;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${p.brand} | ${p.name}',
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Qty: ${item.quantity}',
                            style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textMuted),
                          ),
                          Text(
                            '₹${(p.price * item.quantity).toStringAsFixed(0)}',
                            style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),

              const Divider(height: 24, color: AppColors.borderLight),

              // Subtotal
              _buildSummaryRow('Subtotal', '₹${cart.totalAmount.toStringAsFixed(0)}'),
              const SizedBox(height: 8),
              _buildSummaryRow('Delivery', 'Free', valueColor: AppColors.successGreen),
              
              const Divider(height: 24, color: AppColors.borderLight),
              
              // Total
              _buildSummaryRow('Total', '₹${cart.totalAmount.toStringAsFixed(0)}', bold: true),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Payment Method Card
        Container(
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
                'Payment Method',
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),

              // Option 1: Pay Online
              _buildPaymentOption('online', 'Pay Online'),
              const SizedBox(height: 12),
              // Option 2: Cash on Delivery
              _buildPaymentOption('cod', 'Cash on Delivery'),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Place Order Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _isProcessing ? null : _placeOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.successGreen,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              elevation: 0,
            ),
            child: _isProcessing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                  )
                : Text(
                    'Place Order ➔',
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool bold = false, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
            color: bold ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String val, String label) {
    final isSelected = _paymentMethod == val;
    return GestureDetector(
      onTap: () => setState(() => _paymentMethod = val),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: isSelected ? AppColors.brandBlue : AppColors.borderLight),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? AppColors.brandBlue : Colors.grey, width: 2),
              ),
              child: Center(
                child: isSelected
                    ? Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.brandBlue,
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterStrip() {
    return Container(
      color: AppColors.headerBg,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFooterItem(Icons.local_shipping_outlined, 'Free Shipping'),
          _buildFooterItem(Icons.headset_mic_outlined, '24x7 Support'),
          _buildFooterItem(Icons.discount_outlined, 'Affordable Prices'),
        ],
      ),
    );
  }

  Widget _buildFooterItem(IconData icon, String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 6),
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.white70),
        ),
      ],
    );
  }
}
