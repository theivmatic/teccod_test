part of 'orders_bloc.dart';

sealed class OrdersState extends Equatable {
  OrderEntity? get order;
  bool? get isLoading;
  String? get errorMessage;

  @override
  List<Object?> get props => [order, isLoading, errorMessage];

  OrdersState copyWith({
    Optional<OrderEntity>? order,
    Optional<bool>? isLoading,
    Optional<String>? errorMessage,
  });
}

final class OrdersInitialState extends OrdersState {
  @override
  final OrderEntity? order;
  @override
  final bool? isLoading;
  @override
  final String? errorMessage;

  OrdersInitialState({this.order, this.isLoading, this.errorMessage});

  @override
  OrdersState copyWith({
    Optional<OrderEntity>? order,
    Optional<bool>? isLoading,
    Optional<String>? errorMessage,
  }) => OrdersInitialState(
    order: order?.hasValue == true ? order!.value : this.order,
    isLoading: isLoading?.hasValue == true ? isLoading!.value : this.isLoading,
    errorMessage: errorMessage?.hasValue == true
        ? errorMessage!.value
        : this.errorMessage,
  );
}
