import 'package:flutter/material.dart';
import 'package:teccod_test/feature/orders/presentation/view/create_order.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: CreateOrderPage());
  }
}
