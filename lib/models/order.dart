import 'package:kc_app/models/customer.dart';

class Order {
  final int? id;
  final Customer customer;
  final String orderDate;
  final double totalAmount;
  final String status;

  Order({
    this.id,
    required this.customer,
    required this.orderDate,
    required this.totalAmount,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id ?? 0,
      'customer': customer.toMap(),
      'orderDate': orderDate,
      'totalAmount': totalAmount,
      'status': status,
    };
  }
}
