import 'package:teccod_test/feature/orders/domain/entities/order.dart';

abstract class OrdersRepo {
  Future<OrderEntity> createOrder({
    required int userId,
    required int serviceId,
  });
}
