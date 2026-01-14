import 'product.dart';

class Order {
  final String id;
  final List<OrderItem> items;
  String status;
  final DateTime orderDate;
  final double totalAmount;
  final String deliveryAddress;

  Order({
    required this.id,
    required this.items,
    required this.status,
    required this.orderDate,
    required this.totalAmount,
    required this.deliveryAddress,
  });
}

class OrderItem {
  final Product product;
  final int quantity;
  final String size;
  final String color;

  OrderItem({
    required this.product,
    required this.quantity,
    required this.size,
    required this.color,
  });
}

