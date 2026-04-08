import 'product_model.dart';

enum DeliveryStatus { pending, confirmed, inProgress, delivered }

class DeliveryModel {
  final String id;
  final ProductModel product;
  final int    quantity;
  final double spicyLevel;
  final List<String> toppings;
  final List<String> sideOptions;
  final DateTime     createdAt;
  final DeliveryStatus status;

  const DeliveryModel({
    required this.id, required this.product, required this.quantity,
    required this.spicyLevel, required this.toppings, required this.sideOptions,
    required this.createdAt, this.status = DeliveryStatus.pending,
  });

  double get subtotal    => product.price * quantity;
  double get taxes       => subtotal * 0.05;
  double get deliveryFee => 1.5;
  double get grandTotal  => subtotal + taxes + deliveryFee;
  String get formattedTotal => '\$${grandTotal.toStringAsFixed(2)}';
}