import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  RangeValues _priceRange = const RangeValues(0, 1000);
  double _minRating = 0;
  bool _inStockOnly = false;
  String _sortBy = 'relevance';

  RangeValues get priceRange => _priceRange;
  double get minRating => _minRating;
  bool get inStockOnly => _inStockOnly;
  String get sortBy => _sortBy;

  void setPriceRange(RangeValues range) {
    _priceRange = range;
    notifyListeners();
  }

  void setMinRating(double rating) {
    _minRating = rating;
    notifyListeners();
  }

  void setInStockOnly(bool value) {
    _inStockOnly = value;
    notifyListeners();
  }

  void setSortBy(String value) {
    _sortBy = value;
    notifyListeners();
  }

  void resetFilters() {
    _priceRange = const RangeValues(0, 1000);
    _minRating = 0;
    _inStockOnly = false;
    _sortBy = 'relevance';
    notifyListeners();
  }
}