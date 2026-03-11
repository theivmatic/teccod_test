import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:teccod_test/core/network/api_exception.dart';
import 'package:teccod_test/core/utils/optional.dart';
import 'package:teccod_test/feature/orders/domain/entities/order.dart';
import 'package:teccod_test/feature/orders/domain/repo/orders_repo.dart';

part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final OrdersRepo _ordersRepo;

  OrdersBloc(this._ordersRepo) : super(OrdersInitialState()) {
    on<OrdersEvent>(
      (event, emit) => switch (event) {
        CreateOrderEvent() => _onCreateOrder(event, emit),
      },
    );
  }

  FutureOr<void> _onCreateOrder(
    CreateOrderEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: Optional.of(true),
        errorMessage: Optional.of(null),
      ),
    );

    try {
      // To test artificial success request
      // Delay to imitate real request time
      await Future.delayed(const Duration(seconds: 2), () {
        final order = OrderEntity(
          orderId: 1,
          status: 'success',
          paymentUrl: 'https://www.google.com',
        );

        emit(
          state.copyWith(
            order: Optional.of(order),
            isLoading: Optional.of(false),
          ),
        );
      });

      // To test network error
      // final order = await _ordersRepo.createOrder(
      //   userId: event.userId,
      //   serviceId: event.serviceId,
      // );

      // emit(
      //   state.copyWith(
      //     order: Optional.of(order),
      //     isLoading: Optional.of(false),
      //   ),
      // );
    } on ApiException catch (e) {
      // Delay to imitate real request time
      await Future.delayed(const Duration(seconds: 2), () {
        emit(
          state.copyWith(
            isLoading: Optional.of(false),
            errorMessage: Optional.of(e.toString()),
          ),
        );
      });
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: Optional.of(false),
          errorMessage: Optional.of(e.toString()),
        ),
      );
    }
  }
}
