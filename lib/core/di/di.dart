import 'package:teccod_test/core/network/api_client.dart';
import 'package:teccod_test/feature/orders/data/repo/orders_repo_impl.dart';
import 'package:teccod_test/feature/orders/domain/repo/orders_repo.dart';

class DI {
  static late final ApiClient apiClient;
  static late final OrdersRepo orderRepo;

  static void init() {
    apiClient = ApiClient(baseUrl: '');

    orderRepo = OrdersRepoImpl(apiClient);
  }
}
