import 'package:flutter/foundation.dart';
import '../models/delivery_model.dart';
import '../models/product_model.dart';

/// Maneja TODA la lógica del flujo completo de pedido.
class DeliveryController extends ChangeNotifier {
  final List<DeliveryModel> _orders = [];
  ProductModel? _selectedProduct;
  int    _quantity   = 1;
  double _spicyLevel = 0.3;
  List<String> _toppings    = [];
  List<String> _sideOptions = [];
  bool   _processing    = false;
  bool   _paySuccess    = false;
  String _paymentMethod = 'credit';

  List<DeliveryModel> get orders          => List.unmodifiable(_orders);
  ProductModel?       get selectedProduct => _selectedProduct;
  int                 get quantity        => _quantity;
  double              get spicyLevel      => _spicyLevel;
  List<String>        get selectedToppings    => List.unmodifiable(_toppings);
  List<String>        get selectedSideOptions => List.unmodifiable(_sideOptions);
  bool                get isProcessingPayment => _processing;
  bool                get paymentSuccess      => _paySuccess;
  String              get selectedPayment     => _paymentMethod;

  final List<String> availableToppings    = ['Tomato', 'Onion', 'Pickles', 'Bacon'];
  final List<String> availableSideOptions = ['Fries', 'Coleslaw', 'Salad', 'Onion Rings'];

  double get subtotal    => (_selectedProduct?.price ?? 0) * _quantity;
  double get taxes       => subtotal * 0.05;
  double get deliveryFees => 1.5;
  double get grandTotal  => subtotal + taxes + deliveryFees;

  String get formattedSubtotal => '\$${subtotal.toStringAsFixed(2)}';
  String get formattedTaxes    => '\$${taxes.toStringAsFixed(2)}';
  String get formattedDelivery => '\$${deliveryFees.toStringAsFixed(2)}';
  String get formattedTotal    => '\$${grandTotal.toStringAsFixed(2)}';

  void selectProduct(ProductModel p) {
    _selectedProduct = p; _quantity = 1; _spicyLevel = 0.3;
    _toppings = []; _sideOptions = []; notifyListeners();
  }

  void incrementQuantity() { _quantity++; notifyListeners(); }
  void decrementQuantity() { if (_quantity > 1) { _quantity--; notifyListeners(); } }
  void updateSpicyLevel(double v) { _spicyLevel = v; notifyListeners(); }
  void selectPaymentMethod(String m) { _paymentMethod = m; notifyListeners(); }

  void toggleTopping(String t) {
    _toppings = _toppings.contains(t)
        ? _toppings.where((x) => x != t).toList()
        : [..._toppings, t];
    notifyListeners();
  }

  void toggleSideOption(String o) {
    _sideOptions = _sideOptions.contains(o)
        ? _sideOptions.where((x) => x != o).toList()
        : [..._sideOptions, o];
    notifyListeners();
  }

  Future<void> processPayment() async {
    if (_selectedProduct == null) return;
    _processing = true; notifyListeners();
    await Future.delayed(const Duration(seconds: 2)); // simulación API
    _orders.add(DeliveryModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      product: _selectedProduct!, quantity: _quantity, spicyLevel: _spicyLevel,
      toppings: List.from(_toppings), sideOptions: List.from(_sideOptions),
      createdAt: DateTime.now(), status: DeliveryStatus.confirmed,
    ));
    _processing = false; _paySuccess = true; notifyListeners();
  }

  void resetAfterSuccess() {
    _paySuccess = false; _selectedProduct = null; notifyListeners();
  }
}