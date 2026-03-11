part of 'orders_bloc.dart';

sealed class OrdersEvent {}

class CreateOrderEvent extends OrdersEvent {
  final int userId;
  final int serviceId;

  CreateOrderEvent({required this.userId, required this.serviceId});
}
