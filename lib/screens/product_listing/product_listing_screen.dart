import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_nav_bar.dart';
import '../../widgets/product_card.dart';
import '../../data/mock_data.dart';


class ProductListingScreen extends StatefulWidget {
  final String category;
  final String? filterOption;

  const ProductListingScreen({super.key, required this.category, this.filterOption});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  String _sortBy = 'Latest';
  String _selectedCategory = '';
  List<Product> _products = [];
  bool _isFiltered = false;
  bool _fallbackToAll = false;

  final List<String> _sortOptions = ['Latest', 'Price: Low to High', 'Price: High to Low', 'Rating'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.category;
    _loadProducts();
  }

  bool _productMatchesFilter(Product product, String filter) {
    String normalize(String s) {
      return s
          .toLowerCase()
          .replaceAll('"', 'inch')
          .replaceAll('inches', 'inch')
          .replaceAll('liters', 'l')
          .replaceAll('liter', 'l')
          .replaceAll(' ', '')
          .replaceAll('(', '')
          .replaceAll(')', '');
    }

    final normFilter = normalize(filter);
    if (normFilter.isEmpty) return true;

    final normName = normalize(product.name);
    if (normName.contains(normFilter)) return true;

    for (final val in product.specifications.values) {
      if (normalize(val).contains(normFilter)) return true;
    }

    return false;
  }

  void _loadProducts() {
    setState(() {
      List<Product> rawProducts;
      if (_selectedCategory == 'All') {
        rawProducts = List.from(MockData.products);
      } else {
        rawProducts = MockData.getProductsByCategory(_selectedCategory);
      }

      if (widget.filterOption != null) {
        _isFiltered = true;
        final filtered = rawProducts.where((p) => _productMatchesFilter(p, widget.filterOption!)).toList();
        if (filtered.isNotEmpty) {
          _products = filtered;
          _fallbackToAll = false;
        } else {
          _products = rawProducts;
          _fallbackToAll = true;
        }
      } else {
        _isFiltered = false;
        _fallbackToAll = false;
        _products = rawProducts;
      }
      _sortProducts();
    });
  }

  void _sortProducts() {
    switch (_sortBy) {
      case 'Price: Low to High':
        _products.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        _products.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Rating':
        _products.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        break;
    }
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _buildFilterSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyBg,
      body: Column(
        children: [
          const AppHeader(),
          const CategoryNavBar(),
          // FIX 3 & 4: Breadcrumb with working Back button and Home navigation
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                // Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back_ios, size: 14, color: AppColors.brandBlue),
                ),
                const SizedBox(width: 4),
                // Home - tapping goes back to home
                GestureDetector(
                  onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
                  child: Text('Home', style: GoogleFonts.inter(fontSize: 12, color: AppColors.brandBlue)),
                ),
                Text(' / ', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                Text('Products', style: GoogleFonts.inter(fontSize: 12, color: AppColors.brandBlue)),
                Text(' / ', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                Text(_selectedCategory, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          // Filter alert strip
          if (_isFiltered)
            Container(
              color: const Color(0xFFF1F6FE),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    _fallbackToAll ? Icons.info_outline : Icons.filter_alt_outlined,
                    size: 16,
                    color: _fallbackToAll ? AppColors.dangerRed : AppColors.brandBlue,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(fontSize: 12, color: AppColors.textPrimary),
                        children: _fallbackToAll
                            ? [
                                const TextSpan(text: 'Option "'),
                                TextSpan(
                                  text: widget.filterOption,
                                  style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                                ),
                                const TextSpan(text: '" is currently out of stock. Showing all '),
                                TextSpan(
                                  text: _selectedCategory,
                                  style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                                ),
                                const TextSpan(text: ' products instead.'),
                              ]
                            : [
                                const TextSpan(text: 'Showing results for size/capacity: '),
                                TextSpan(
                                  text: widget.filterOption,
                                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: AppColors.brandBlue),
                                ),
                              ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isFiltered = false;
                        _fallbackToAll = false;
                        if (_selectedCategory == 'All') {
                          _products = List.from(MockData.products);
                        } else {
                          _products = MockData.getProductsByCategory(_selectedCategory);
                        }
                        _sortProducts();
                      });
                    },
                    child: const Icon(Icons.close, size: 16, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          // Toolbar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Showing ${_products.length} products',
                    style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
                  ),
                ),
                // Filter button
                GestureDetector(
                  onTap: _showFilterSheet,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.brandBlue),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.filter_list, size: 14, color: AppColors.brandBlue),
                        const SizedBox(width: 4),
                        Text('Filter', style: GoogleFonts.inter(fontSize: 12, color: AppColors.brandBlue, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Sort dropdown
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderLight),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _sortBy,
                      isDense: true,
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.textPrimary),
                      items: _sortOptions.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _sortBy = val;
                            _sortProducts();
                          });
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Products grid
          Expanded(
            child: _products.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.inbox_outlined, size: 60, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        Text('No products found', style: GoogleFonts.inter(fontSize: 16, color: AppColors.textMuted)),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.62,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: _products.length,
                    itemBuilder: (context, i) => ProductCard(product: _products[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSheet() {
    String tempCategory = _selectedCategory;
    return StatefulBuilder(
      builder: (context, setSheetState) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Filter Products', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700)),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                ],
              ),
              const Divider(),
              Text('Categories', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...MockData.categories.map((cat) => GestureDetector(
                onTap: () => setSheetState(() => tempCategory = cat.name),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Radio<String>(
                        value: cat.name,
                        groupValue: tempCategory,
                        onChanged: (val) => setSheetState(() => tempCategory = val!),
                        activeColor: AppColors.brandBlue,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${cat.name} (${cat.productCount})',
                        style: GoogleFonts.inter(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      _selectedCategory = tempCategory;
                      _loadProducts();
                    });
                  },
                  child: Text('Apply Filters', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
