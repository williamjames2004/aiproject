import 'package:flutter/material.dart';
import '../features/auth/presentation/pages/auth_choice_page.dart';
import '../core/routes/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Junon AI',
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: '/',
      home: Scaffold(
        body: Center(
          child: AuthChoicePage(),
        ),
      ),
    );
  }
}