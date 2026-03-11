import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod_test/core/di/di.dart';
import 'package:teccod_test/core/observers/bloc_observer.dart';
import 'package:teccod_test/feature/app.dart';
import 'package:teccod_test/feature/orders/domain/bloc/orders_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // DI initialization
  DI.init();

  Bloc.observer = AppBlocObserver();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => OrdersBloc(DI.orderRepo))],
      child: const App(),
    );
  }
}
