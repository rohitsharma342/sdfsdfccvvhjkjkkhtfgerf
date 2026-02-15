import 'package:flutter/material.dart';
import '../data/models/product.dart';
import '../data/models/category.dart';
import '../data/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  List<Category> _categories = [];
  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  double _minPrice = 0;
  double _maxPrice = 1000;
  double _minRating = 0;
  bool _inStockOnly = false;

  List<Product> get products => _filteredProducts;
  List<Product> get trendingProducts => _products.where((p) => p.isTrending).toList();
  List<Category> get categories => _categories;
  String get selectedCategoryId => _selectedCategoryId;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  double get minRating => _minRating;
  bool get inStockOnly => _inStockOnly;

  ProductProvider() {
    loadProducts();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _products = ProductRepository.getProducts();
      _categories = ProductRepository.getCategories();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    _applyFilters();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.trim();
    _applyFilters();
    notifyListeners();
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    _applyFilters();
    notifyListeners();
  }

  void setMinRating(double rating) {
    _minRating = rating;
    _applyFilters();
    notifyListeners();
  }

  void setInStockOnly(bool value) {
    _inStockOnly = value;
    _applyFilters();
    notifyListeners();
  }

  void resetFilters() {
    _minPrice = 0;
    _maxPrice = 1000;
    _minRating = 0;
    _inStockOnly = false;
    _searchQuery = '';
    _selectedCategoryId = 'all';
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredProducts = _products.where((product) {
      if (_selectedCategoryId != 'all' && product.category != _selectedCategoryId) {
        return false;
      }

      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        if (!product.name.toLowerCase().contains(query) &&
            !product.description.toLowerCase().contains(query)) {
          return false;
        }
      }

      if (product.price < _minPrice || product.price > _maxPrice) {
        return false;
      }

      if (product.rating < _minRating) {
        return false;
      }

      if (_inStockOnly && !product.isInStock) {
        return false;
      }

      return true;
    }).toList();
  }
}