import 'package:flutter/material.dart';
import 'package:occi_travel_app/config/app_router.dart';
import 'package:occi_travel_app/presentation/providers/auth/login_form_provider.dart';
import 'package:provider/provider.dart';

void main() => runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => LoginFormProvider()),
    ],
    child: GestureDetector(
      onTap: () {
         FocusManager.instance.primaryFocus?.unfocus();
      },
      child: const MyApp()
    ),
  )
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'OcciTravel App',
      routerConfig: appRouter,
    );
  }
}