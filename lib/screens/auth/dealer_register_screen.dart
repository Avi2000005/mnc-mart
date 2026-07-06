import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class DealerRegisterScreen extends StatefulWidget {
  const DealerRegisterScreen({super.key});

  @override
  State<DealerRegisterScreen> createState() => _DealerRegisterScreenState();
}

class _DealerRegisterScreenState extends State<DealerRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form Controllers
  final _ownerNameController = TextEditingController();
  final _ownerNumberController = TextEditingController();
  final _ownerEmailController = TextEditingController();
  final _panController = TextEditingController();
  final _gstController = TextEditingController();
  final _cityController = TextEditingController();
  final _pinCodeController = TextEditingController();
  final _stateController = TextEditingController();
  final _addressController = TextEditingController();

  // Document Upload States
  String _chequeFile = 'No file chosen';
  String _shopActFile = 'No file chosen';
  String _shopPhotosFile = 'No file chosen';
  
  bool _isLoading = false;

  @override
  void dispose() {
    _ownerNameController.dispose();
    _ownerNumberController.dispose();
    _ownerEmailController.dispose();
    _panController.dispose();
    _gstController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    _stateController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _submitRegistration() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(milliseconds: 1500));
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Dealer registration submitted successfully!', style: GoogleFonts.inter()),
            backgroundColor: AppColors.successGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  void _mockPickFile(String documentType) {
    setState(() {
      switch (documentType) {
        case 'cheque':
          _chequeFile = 'cancelled_cheque_copy.pdf';
          break;
        case 'shopAct':
          _shopActFile = 'shop_act_license.jpg';
          break;
        case 'photos':
          _shopPhotosFile = 'store_front_view.png, inside_view.jpg';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      appBar: AppBar(
        backgroundColor: AppColors.headerBg,
        foregroundColor: Colors.white,
        title: Text(
          'Dealer Registration',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'Dealer Registration Form',
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // ─── Owner Details Section ───
                _buildSectionHeader('Owner Details'),
                const SizedBox(height: 16),
                _buildFieldRow(
                  _buildTextField('Owner Name', 'Enter owner name', _ownerNameController),
                  _buildTextField('Owner Number', 'Enter owner mobile number', _ownerNumberController, keyboardType: TextInputType.phone),
                  context,
                ),
                const SizedBox(height: 16),
                _buildFieldRow(
                  _buildTextField('Owner Email', 'Enter owner email address', _ownerEmailController, keyboardType: TextInputType.emailAddress),
                  _buildTextField('PAN', 'Enter PAN number', _panController),
                  context,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: MediaQuery.of(context).size.width > 600
                      ? (MediaQuery.of(context).size.width - 68) / 2
                      : double.infinity,
                  child: _buildTextField('GST Number', 'Enter GSTIN (Optional)', _gstController, required: false),
                ),
                const SizedBox(height: 32),

                // ─── Shop Details Section ───
                _buildSectionHeader('Shop Details'),
                const SizedBox(height: 16),
                _buildFieldRow(
                  _buildTextField('City', 'Enter city', _cityController),
                  _buildTextField('Pin Code', 'Enter pin code', _pinCodeController, keyboardType: TextInputType.number),
                  context,
                ),
                const SizedBox(height: 16),
                _buildFieldRow(
                  _buildTextField('State', 'Enter state', _stateController),
                  const SizedBox.shrink(), // placeholder for alignment
                  context,
                ),
                const SizedBox(height: 16),
                _buildTextField('Shop Address', 'Enter complete shop address', _addressController, maxLines: 3),
                const SizedBox(height: 32),

                // ─── Documents Upload Section ───
                _buildSectionHeader('Documents Upload'),
                const SizedBox(height: 16),
                _buildDocumentPickersRow(context),
                const SizedBox(height: 40),

                // ─── Submit Button ───
                Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: 200,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitRegistration,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brandBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        elevation: 0,
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : Text(
                              'Submit Registration',
                              style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Component Builders ───

  Widget _buildSectionHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        Container(
          width: 50,
          height: 3,
          decoration: BoxDecoration(
            color: AppColors.brandBlue,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    String hint,
    TextEditingController controller, {
    bool required = true,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: GoogleFonts.inter(fontSize: 13.5),
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          validator: (val) {
            if (required && (val == null || val.trim().isEmpty)) {
              return 'Please enter your $label';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildFieldRow(Widget left, Widget right, BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 600) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: left),
          const SizedBox(width: 20),
          Expanded(child: right),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          left,
          const SizedBox(height: 16),
          if (right is! SizedBox) right,
        ],
      );
    }
  }

  Widget _buildFilePickerField(String label, String fileName, VoidCallback onTap, {bool multiple = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderLight),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5),
                      bottomLeft: Radius.circular(5),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      multiple ? 'Choose files' : 'Choose file',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      fileName,
                      style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.textMuted),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentPickersRow(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final pickCheque = _buildFilePickerField('Cancelled Cheque', _chequeFile, () => _mockPickFile('cheque'));
    final pickShopAct = _buildFilePickerField('Shop Act', _shopActFile, () => _mockPickFile('shopAct'));
    final pickPhotos = _buildFilePickerField('Shop Photos', _shopPhotosFile, () => _mockPickFile('photos'), multiple: true);

    if (width > 800) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: pickCheque),
          const SizedBox(width: 16),
          Expanded(child: pickShopAct),
          const SizedBox(width: 16),
          Expanded(child: pickPhotos),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pickCheque,
          const SizedBox(height: 16),
          pickShopAct,
          const SizedBox(height: 16),
          pickPhotos,
        ],
      );
    }
  }
}
