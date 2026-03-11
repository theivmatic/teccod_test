import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod_test/core/di/di.dart';
import 'package:teccod_test/core/widgets/app_button.dart';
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
          body: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                child: state.errorMessage != null && state.errorMessage != ''
                    ? Text(state.errorMessage!)
                    : const SizedBox(),
              ),
            ],
          ),
          floatingActionButtonLocation: .centerDocked,
          floatingActionButton: AppButton(
            title: 'Create Order',
            loading: state.isLoading == true,
            onPressed: () {},
          ),
        );
      },
    );
  }
}
