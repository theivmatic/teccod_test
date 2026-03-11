import 'package:teccod_test/core/network/api_client.dart';
import 'package:teccod_test/core/network/api_exception.dart';
import 'package:teccod_test/core/network/api_routes.dart';
import 'package:teccod_test/feature/orders/domain/entities/order.dart';
import 'package:teccod_test/feature/orders/domain/repo/orders_repo.dart';

class OrdersRepoImpl implements OrdersRepo {
  final ApiClient apiClient;

  OrdersRepoImpl(this.apiClient);

  @override
  Future<OrderEntity> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    try {
      final data = {'userId': userId, 'serviceId': serviceId};

      final response = await apiClient.post(ApiRoutes.createOrder, data: data);

      return OrderEntity.fromJson(response.data);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to create order: $e');
    }
  }
}
