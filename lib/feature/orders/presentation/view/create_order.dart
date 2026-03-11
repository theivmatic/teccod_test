import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod_test/core/di/di.dart';
import 'package:teccod_test/core/widgets/app_button.dart';
import 'package:teccod_test/core/widgets/loader.dart';
import 'package:teccod_test/feature/orders/domain/bloc/orders_bloc.dart';

class CreateOrderPage extends StatelessWidget {
  const CreateOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrdersBloc(DI.orderRepo),
      child: _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersBloc, OrdersState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Create Order')),
          body: Padding(
            padding: const .symmetric(horizontal: 16),
            child: CustomScrollView(
              slivers: [
                state.isLoading == true
                    ? const SliverFillRemaining(
                        child: Center(child: AppLoader(color: Colors.blue)),
                      )
                    : const SliverToBoxAdapter(),
                state.order != null
                    ? SliverToBoxAdapter(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text('Order ID: ${state.order!.orderId}'),
                                Text('Status: ${state.order!.status}'),
                                Text(
                                  'Payment URL: ${state.order!.paymentUrl!}',
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : const SliverToBoxAdapter(),
                state.errorMessage != null && state.errorMessage != ''
                    ? SliverFillRemaining(
                        child: Center(child: Text(state.errorMessage!)),
                      )
                    : const SliverToBoxAdapter(),
              ],
            ),
          ),
          floatingActionButtonLocation: .centerDocked,
          floatingActionButton: Padding(
            padding: const .symmetric(horizontal: 16),
            child: AppButton(
              title: 'Create Order',
              textColor: Colors.white,
              loading: state.isLoading == true,
              onPressed: () => context.read<OrdersBloc>().add(
                CreateOrderEvent(userId: 1, serviceId: 1),
              ),
            ),
          ),
        );
      },
    );
  }
}
