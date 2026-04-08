import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class ProductController extends ChangeNotifier {
  List<ProductModel> _all = [];
  List<ProductModel> _filtered = [];
  String _category = 'All';
  bool   _isLoading = false;

  List<ProductModel> get products         => _filtered;
  String             get selectedCategory => _category;
  bool               get isLoading        => _isLoading;
  final List<String> categories = ['All', 'Combos', 'Sliders', 'Classic'];

  ProductController() { _loadProducts(); }

  void _loadProducts() {
    _isLoading = true; notifyListeners();
    _all = const [
      ProductModel(id:'1', name:"Cheeseburger Wendy's Burger",
        description:"Classic fast food burger with melted cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
        price:8.24, rating:4.9, deliveryTime:26, imageUrl:'🍔', category:'All'),
      ProductModel(id:'2', name:'Hamburger Veggie Burger',
        description:"Fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
        price:9.99, rating:4.8, deliveryTime:14, imageUrl:'🥗', category:'Sliders'),
      ProductModel(id:'3', name:'Hamburger Chicken Burger',
        description:"A delicious and healthier alternative to traditional beef burgers.",
        price:12.48, rating:4.6, deliveryTime:42, imageUrl:'🐔', category:'Combos'),
      ProductModel(id:'4', name:'Fried Chicken Burger',
        description:"Crispy and savory, hand-breaded and deep-fried to perfection.",
        price:26.99, rating:4.5, deliveryTime:14, imageUrl:'🍗', category:'Classic'),
    ];
    _filtered = List.from(_all);
    _isLoading = false; notifyListeners();
  }

  void selectCategory(String c) { _category = c; _applyFilters(); }

  void search(String q) {
    _filtered = _all.where((p) {
      final matchCat  = _category == 'All' || p.category == _category;
      final matchText = q.isEmpty || p.name.toLowerCase().contains(q.toLowerCase());
      return matchCat && matchText;
    }).toList();
    notifyListeners();
  }

  void toggleFavorite(String id) {
    _all = _all.map((p) => p.id == id ? p.copyWith(isFavorite: !p.isFavorite) : p).toList();
    _applyFilters();
  }

  void _applyFilters() {
    _filtered = _all.where((p) =>
      (_category == 'All' || p.category == _category)).toList();
    notifyListeners();
  }
}