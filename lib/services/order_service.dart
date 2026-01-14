import '../models/order.dart';
import '../data/dummy_data.dart';

class OrderService {
  static final OrderService _instance = OrderService._internal();
  factory OrderService() => _instance;
  OrderService._internal();

  List<Order> _orders = [];

  List<Order> get orders => _orders;

  void initializeOrders() {
    if (_orders.isEmpty) {
      final products = DummyData.getProducts();
      final now = DateTime.now();

      _orders = [
        Order(
          id: 'ORD001',
          items: [
            OrderItem(
              product: products[0],
              quantity: 2,
              size: 'M',
              color: 'White',
            ),
            OrderItem(
              product: products[1],
              quantity: 1,
              size: 'S',
              color: 'Pink',
            ),
          ],
          status: 'In Processing',
          orderDate: now.subtract(const Duration(days: 2)),
          totalAmount: 109.97,
          deliveryAddress: '123 Main Street, Apt 4B, New York, NY 10001',
        ),
        Order(
          id: 'ORD002',
          items: [
            OrderItem(
              product: products[3],
              quantity: 1,
              size: 'One Size',
              color: 'Red',
            ),
          ],
          status: 'In Processing',
          orderDate: now.subtract(const Duration(days: 5)),
          totalAmount: 34.99,
          deliveryAddress: '123 Main Street, Apt 4B, New York, NY 10001',
        ),
        Order(
          id: 'ORD003',
          items: [
            OrderItem(
              product: products[5],
              quantity: 1,
              size: 'M',
              color: 'White',
            ),
          ],
          status: 'Delivered',
          orderDate: now.subtract(const Duration(days: 10)),
          totalAmount: 45.98,
          deliveryAddress: '123 Main Street, Apt 4B, New York, NY 10001',
        ),
        Order(
          id: 'ORD004',
          items: [
            OrderItem(
              product: products[7],
              quantity: 2,
              size: '30ml',
              color: 'One Color',
            ),
            OrderItem(
              product: products[11],
              quantity: 1,
              size: 'One Size',
              color: 'Black',
            ),
          ],
          status: 'Delivered',
          orderDate: now.subtract(const Duration(days: 15)),
          totalAmount: 75.97,
          deliveryAddress: '123 Main Street, Apt 4B, New York, NY 10001',
        ),
      ];
    }
  }

  List<Order> getOrdersByStatus(String status) {
    initializeOrders();
    return _orders.where((order) => order.status == status).toList();
  }

  bool cancelOrder(String orderId) {
    initializeOrders();
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1 && _orders[index].status == 'In Processing') {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        status: 'Cancelled',
        orderDate: _orders[index].orderDate,
        totalAmount: _orders[index].totalAmount,
        deliveryAddress: _orders[index].deliveryAddress,
      );
      return true;
    }
    return false;
  }
}

