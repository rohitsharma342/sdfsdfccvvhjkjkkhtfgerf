import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/theme.dart';
import '../../../providers/product_provider.dart';

class FilterModal extends StatefulWidget {
  const FilterModal({super.key});

  @override
  State<FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  late RangeValues _priceRange;
  late double _minRating;
  late bool _inStockOnly;

  @override
  void initState() {
    super.initState();
    final provider = context.read<ProductProvider>();
    _priceRange = RangeValues(provider.minPrice, provider.maxPrice);
    _minRating = provider.minRating;
    _inStockOnly = provider.inStockOnly;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.textSecondary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _priceRange = const RangeValues(0, 1000);
                      _minRating = 0;
                      _inStockOnly = false;
                    });
                  },
                  child: const Text(
                    'Reset',
                    style: TextStyle(color: AppTheme.primaryColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Price Range',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${_priceRange.start.toInt()}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  '\$${_priceRange.end.toInt()}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            RangeSlider(
              values: _priceRange,
              min: 0,
              max: 1000,
              divisions: 100,
              activeColor: AppTheme.primaryColor,
              inactiveColor: AppTheme.cardColor,
              onChanged: (values) {
                setState(() => _priceRange = values);
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Minimum Rating',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (index) {
                final rating = index + 1;
                final isSelected = rating <= _minRating;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _minRating = _minRating == rating ? 0 : rating.toDouble();
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Icon(
                      isSelected ? Icons.star : Icons.star_border,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'In Stock Only',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Switch(
                  value: _inStockOnly,
                  activeColor: AppTheme.primaryColor,
                  onChanged: (value) {
                    setState(() => _inStockOnly = value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final provider = context.read<ProductProvider>();
                  provider.setPriceRange(_priceRange.start, _priceRange.end);
                  provider.setMinRating(_minRating);
                  provider.setInStockOnly(_inStockOnly);
                  Navigator.pop(context);
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text('Apply Filters'),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}