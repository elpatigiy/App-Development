import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../theme/app_theme.dart';
import '../models/commodity.dart';
import '../components/cart_action.dart';
import 'product_detail_screen.dart';
import '../services/insforge_service.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  String _selectedCategory = 'All Commodities';

  final TextEditingController _searchController =
  TextEditingController();

  String _searchQuery = '';

  final NumberFormat _currencyFormatter =
  NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 0,
  );

  final List<String> _categories = [
    'All Commodities',
    'Grains',
    'Tubers',
    'Cash Crops',
    'Pulses',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openRequestForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _BuyerRequestBottomSheet(),
    );
  }

  void _openProductDetails(
      BuildContext context,
      Commodity commodity,
      ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ProductDetailScreen(commodity: commodity),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final filteredCommodities =
    mockCommodities.where((commodity) {
      final matchesCategory =
          _selectedCategory == 'All Commodities' ||
              commodity.category == _selectedCategory;

      final matchesSearch =
          commodity.name
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
              commodity.category
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()) ||
              commodity.location
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AgriCommodityConnect',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_shopping_cart, color: AppTheme.secondary),
            onPressed: () => _openRequestForm(context),
            tooltip: 'Request Unlisted Goods',
          ),
          const CartAction(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSearchBar(theme),

            const SizedBox(height: 16),

            _buildFilterPill(),

            const SizedBox(height: 16),

            _buildCategoryChips(),

            const SizedBox(height: 20),

            Expanded(
              child: filteredCommodities.isEmpty
                  ? _buildEmptyState(theme)
                  : ListView.builder(
                itemCount:
                filteredCommodities.length + 1,
                itemBuilder: (context, index) {
                  if (index ==
                      filteredCommodities.length) {
                    return Padding(
                      padding:
                      const EdgeInsets.only(
                        top: 12,
                        bottom: 32,
                      ),
                      child: _buildLoadMore(
                        theme,
                      ),
                    );
                  }

                  final item =
                  filteredCommodities[index];

                  return _buildMarketItem(
                    context: context,
                    commodity: item,
                    theme: theme,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSearchBar(ThemeData theme) {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
      decoration: InputDecoration(
        hintText:
        'Search grains, tubers, or cash crops...',
        hintStyle: TextStyle(
          color: AppTheme.onSurfaceVariant
              .withOpacity(0.5),
          fontSize: 14,
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: AppTheme.onSurfaceVariant,
        ),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
          icon: const Icon(
            Icons.clear,
            size: 20,
          ),
          onPressed: () {
            _searchController.clear();

            setState(() {
              _searchQuery = '';
            });
          },
        )
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppTheme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill() {
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
              Text('Advanced filters coming soon'),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: AppTheme
                .surfaceContainerHighest
                .withOpacity(0.5),
            borderRadius:
            BorderRadius.circular(8),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.tune, size: 16),
              SizedBox(width: 8),
              Text(
                'Filters',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((category) {
          final isSelected =
              _selectedCategory == category;

          return Padding(
            padding:
            const EdgeInsets.only(right: 8),
            child: _buildChip(
              category,
              isSelected,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildChip(
      String label,
      bool isSelected,
      ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.secondary
              : AppTheme.surfaceContainerLow,
          borderRadius:
          BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? Colors.white
                : AppTheme.onSurfaceVariant,
            fontWeight: isSelected
                ? FontWeight.bold
                : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 72,
              color:
              AppTheme.onSurfaceVariant
                  .withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No commodities found',
              style: theme.textTheme.titleMedium
                  ?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or category filters.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(
                color:
                AppTheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadMore(ThemeData theme) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color:
          AppTheme.surfaceContainerHighest,
          borderRadius:
          BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Load More Listings',
              style: theme.textTheme.labelMedium
                  ?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarketItem({
    required BuildContext context,
    required Commodity commodity,
    required ThemeData theme,
  }) {
    return GestureDetector(
      onTap: () =>
          _openProductDetails(
            context,
            commodity,
          ),
      child: Container(
        margin:
        const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                0.03,
              ),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag:
                  'commodity-${commodity.id}',
                  child: ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: commodity.imageUrl
                          .startsWith(
                        'assets/',
                      )
                          ? Image.asset(
                        commodity.imageUrl,
                        fit: BoxFit.cover,
                      )
                          : Image.network(
                        commodity.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (
                            context,
                            error,
                            stackTrace,
                            ) {
                          return Container(
                            color:
                            Colors.grey[
                            300],
                            child:
                            const Center(
                              child: Icon(
                                Icons
                                    .image_not_supported,
                                size: 40,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                if (commodity.verified)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color:
                        AppTheme.primary,
                        borderRadius:
                        BorderRadius.circular(
                          4,
                        ),
                      ),
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .workspace_premium,
                            color: Colors.white,
                            size: 12,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'CERTIFIED',
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 10,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            Padding(
              padding:
              const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          commodity.name,
                          style: theme
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .baseline,
                        textBaseline:
                        TextBaseline
                            .alphabetic,
                        children: [
                          Text(
                            _currencyFormatter
                                .format(
                              commodity.price,
                            ),
                            style: theme
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                              color:
                              const Color(
                                0xFF8B4513,
                              ),
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                          Text(
                            '/${commodity.unit}',
                            style: theme
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                              color:
                              const Color(
                                0xFF8B4513,
                              ),
                              fontWeight:
                              FontWeight
                                  .bold,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(
                        Icons
                            .inventory_2_outlined,
                        size: 14,
                        color: AppTheme
                            .onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Available: ${commodity.availability}',
                        style: theme
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                          color: AppTheme
                              .onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      const Icon(
                        Icons
                            .location_on_outlined,
                        size: 14,
                        color: AppTheme
                            .onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          commodity.location,
                          style: theme
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            color: AppTheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: () =>
                        _openProductDetails(
                          context,
                          commodity,
                        ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      AppTheme.primary,
                      minimumSize:
                      const Size(
                        double.infinity,
                        48,
                      ),
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius
                            .circular(
                          8,
                        ),
                      ),
                    ),
                    child:
                    const Text('View Details'),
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

class _BuyerRequestBottomSheet extends StatefulWidget {
  @override
  State<_BuyerRequestBottomSheet> createState() => _BuyerRequestBottomSheetState();
}

class _BuyerRequestBottomSheetState extends State<_BuyerRequestBottomSheet> {
  final _insforge = InsForgeService();
  final _commodityController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
        top: 32,
        left: 24,
        right: 24,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Request Unlisted Commodity', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Can\'t find what you need? Make an offer to the market.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          _buildField('COMMODITY NAME', 'e.g. White Maize', _commodityController),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildField('QUANTITY', 'e.g. 100 MT', _quantityController)),
              const SizedBox(width: 16),
              Expanded(child: _buildField('OFFER PRICE (₦)', 'e.g. 150000', _priceController, keyboardType: TextInputType.number)),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _isSubmitting ? null : _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.secondary,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: _isSubmitting 
              ? const CircularProgressIndicator(color: Colors.white) 
              : const Text('Send Request to Admin', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller, {TextInputType? keyboardType}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    if (_commodityController.text.isEmpty) return;
    setState(() => _isSubmitting = true);
    
    final result = await _insforge.createBuyerRequest({
      'commodity_name': _commodityController.text,
      'quantity': double.tryParse(_quantityController.text) ?? 0.0,
      'offered_price': double.tryParse(_priceController.text) ?? 0.0,
      'status': 'PENDING',
    });

    if (mounted) {
      setState(() => _isSubmitting = false);
      if (result['error'] == null) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request sent to admin!')));
      }
    }
  }
}