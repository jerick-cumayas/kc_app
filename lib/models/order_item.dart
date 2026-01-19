import 'package:kc_app/models/food.dart';
import 'package:kc_app/models/order.dart';

class OrderItem {
  final int? id;
  final Order order;
  final Food food;
  final int quantity;
  final double price;

  OrderItem({
    this.id,
    required this.order,
    required this.food,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'order': order.toMap(),
      'food': food.toMap(),
      'quantity': quantity,
      'price': price,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id']?.toInt() ?? 0,
      order: json['order'] ?? '',
      food: json['food'] ?? '',
      quantity: json['quantity'] ?? '',
      price: json['price'] ?? '',
    );
  }
}
